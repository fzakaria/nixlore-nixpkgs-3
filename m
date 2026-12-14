From: "UlyssesZh" <UlyssesZh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: documentation: Discrepancy of dependency propagation behavior from manual
Date: Mon, 14 Dec 2026 09:53:42 +0000
Message-ID: <602257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/602257
X-GitHub-Login: UlyssesZh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261214095342.ntTTkPu1qyKUhIuYnMplx8S9n6x4aKQCqlAsHQogMUI@z>

CC @Ericson2314 @edolstra.

Side note: the TeX rendering of `\xrightarrow` and `\xhookrightarrow` is buggy on the web. I do not know how to fix it.

## Documented behavior

This is the part of the Nixpkgs manual documenting the dependency propagation:

Quoted manual
To determine the exact rules for dependency propagation, we start by assigning to each dependency a couple of ternary numbers (`-1` for `build`, `0` for `host`, and `1` for `target`) representing its dependency type, which captures how its host and target platforms are each "offset" from the depending derivation’s host and target platforms. The following table summarize the different combinations that can be obtained:

| Dependency type   | attribute name      | offset   | typical purpose                               |
| ----------------- | ------------------- | -------- | --------------------------------------------- |
| `build → build`   | `depsBuildBuild`    | `-1, -1` | compilers for build helpers                   |
| `build → host`    | `nativeBuildInputs` | `-1, 0`  | build tools, compilers, setup hooks           |
| `build → target`  | `depsBuildTarget`   | `-1, 1`  | compilers to build stdlibs to run on target   |
| `host → host`     | `depsHostHost`      | `0, 0`   | compilers to build C code at runtime (rare)   |
| `host → target`   | `buildInputs`       | `0, 1`   | libraries                                     |
| `target → target` | `depsTargetTarget`  | `1, 1`   | stdlibs to run on target                      |

Algorithmically, we traverse propagated inputs, accumulating every propagated dependency’s propagated dependencies and adjusting them to account for the “shift in perspective” described by the current dependency’s platform offsets. This results in a sort of transitive closure of the dependency relation, with the offsets being approximately summed when two dependency links are combined. We also prune transitive dependencies whose combined offsets go out-of-bounds, which can be viewed as a filter over that transitive closure removing dependencies that are blatantly absurd.

We can define the process precisely with [Natural Deduction](https://en.wikipedia.org/wiki/Natural_deduction) using the inference rules below. This probably seems a bit obtuse, but so is the bash code that actually implements it! [^footnote-stdenv-find-inputs-location] They’re confusing in very different ways so… hopefully if something doesn’t make sense in one presentation, it will in the other!

**Definitions:**

<dl>
<dt>

`dep(h_offset, t_offset, X, Y)`

</dt>
<dd>

Package X has a direct dependency on Y in a position with host offset `h_offset` and target offset `t_offset`.

For example, `nativeBuildInputs = [ Y ]` means `dep(-1, 0, X, Y)`.

</dd>
<dt>

`propagated-dep(h_offset, t_offset, X, Y)`

</dt>
<dd>

Package X has a propagated dependency on Y in a position with host offset `h_offset` and target offset `t_offset`.

For example, `depsBuildTargetPropagated = [ Y ]` means `propagated-dep(-1, 1, X, Y)`.

</dd>
<dt>

`mapOffset(h, t, i) = offs`

</dt>
<dd>

In a package X with a dependency on Y in a position with host offset `h` and target offset `t`, Y's transitive dependency Z in a position with offset `i` is mapped to offset `offs` in X.

</dd>
</dl>

Truth table of `mapOffset(h, t, i)`
`x` means that the dependency was discarded because `h + i ∉ {-1, 0, 1}`.
```
  h |   t  || i=-1 |  i=0 |  i=1
----|------||------|------|-----
 -1 |  -1  ||   x  |  -1  |  -1
 -1 |   0  ||   x  |  -1  |   0
 -1 |   1  ||   x  |  -1  |   1
  0 |   0  ||  -1  |   0  |   0
  0 |   1  ||  -1  |   0  |   1
  1 |   1  ||   0  |   1  |   x
```
```
let mapOffset(h, t, i) = i + (if i <= 0 then h else t - 1)

propagated-dep(h0, t0, A, B)
propagated-dep(h1, t1, B, C)
h0 + h1 in {-1, 0, 1}
h0 + t1 in {-1, 0, 1}
-------------------------------------- Transitive property
propagated-dep(mapOffset(h0, t0, h1),
               mapOffset(h0, t0, t1),
               A, C)
```
```
let mapOffset(h, t, i) = i + (if i <= 0 then h else t - 1)

dep(h0, t0, A, B)
propagated-dep(h1, t1, B, C)
h0 + h1 in {-1, 0, 1}
h0 + t1 in {-1, 0, 1}
----------------------------- Take immediate dependencies' propagated dependencies
propagated-dep(mapOffset(h0, t0, h1),
               mapOffset(h0, t0, t1),
               A, C)
```
```
propagated-dep(h, t, A, B)
----------------------------- Propagated dependencies count as dependencies
dep(h, t, A, B)
```
Some explanation of this monstrosity is in order. In the common case of `nativeBuildInputs` or `buildInputs`, the target offset of a dependency is one greater than the host offset: `t = h + 1`. That means that:
```
let f(h, t, i) = i + (if i <= 0 then h else t - 1)
let f(h, h + 1, i) = i + (if i <= 0 then h else (h + 1) - 1)
let f(h, h + 1, i) = i + (if i <= 0 then h else h)
let f(h, h + 1, i) = i + h
```
This is where “sum-like” comes in from above: We can just sum all of the host offsets to get the host offset of the transitive dependency. The target offset is the transitive dependency is the host offset + 1, just as it was with the dependencies composed to make this transitive one; it can be ignored as it doesn’t add any new information.

Because of the bounds checks, the uncommon cases are `h = t` (`depsBuildBuild`, etc) and `h + 2 = t` (`depsBuildTarget`).

In the former case, the motivation for `mapOffset` is that since its host and target platforms are the same, no transitive dependency of it should be able to “discover” an offset greater than its reduced target offsets. `mapOffset` effectively “squashes” all its transitive dependencies’ offsets so that none will ever be greater than the target offset of the original `h = t` package.

In the other case, `h + 1` (0) is skipped over between the host (-1) and target (1) offsets. Instead of squashing the offsets, we need to “rip” them apart so no transitive dependency’s offset is 0.

Overall, the unifying theme here is that propagation shouldn’t be introducing transitive dependencies involving platforms the depending package is unaware of. \[One can imagine the depending package asking for dependencies with the platforms it knows about; other platforms it doesn’t know how to ask for. The platform description in that scenario is a kind of unforgeable capability.\] The offset bounds checking and definition of `mapOffset` together ensure that this is the case. Discovering a new offset is discovering a new platform, and since those platforms weren’t in the derivation “spec” of the needing package, they cannot be relevant. From a capability perspective, we can imagine that the host and target platforms of a package are the capabilities a package requires, and the depending package must provide the capability to the dependency.

[^footnote-stdenv-find-inputs-location]: The `findInputs` function, currently residing in `pkgs/stdenv/generic/setup.sh`, implements the propagation logic.

This is very long to read, so I summarize it here, using better (in my opinion) notations. Each dependency type is denoted by an ordered pair $d=(h,t)$ of two platform offsets, where the host offset $h=-1,0,1$ and the target offset $t=-1,0,1$ and $h\le t$. The offset values $-1,0,1$ respectively mean build, host, and target platform of the depending package, so denote them as $B,H,T$ for better readability, so $d=BB,BT,\dots$ etc. Use $\xhookrightarrow{d}$ to denote propagated dependencies and use $\xrightarrow{d}$ to denote (normal) dependencies. For example, ${x\xhookrightarrow{BT}y}$ means $y$ is in `depsBuildTargetPropagated` of $x$, and ${y\xrightarrow{BB}z}$ means $z$ is in `depsBuildBuild` of $y$. The propagation rules are
```math
\frac{x\xhookrightarrow{d}y\qquad y\xhookrightarrow{e}z}{x\xhookrightarrow{d\circ e}z},\qquad
\frac{x\xrightarrow{d}y\qquad y\xhookrightarrow{e}z}{x\xhookrightarrow{d\circ e}z},\qquad
\frac{x\xhookrightarrow{d}y}{x\xrightarrow{d}y},
```
where the binary operation $\circ$, meaning dependency composition, is defined as $(h,t)\circ(h',t')\coloneqq(f_{h,t}(h'),f_{h,t}(t'))$, where $f_{h,t}(i)$ is the offset mapping function (denoted as $\mathrm{mapOffset}(h,t,i)$ in the manual)
```math
f_{h,t}(i)\coloneqq\begin{dcases}
\mathrm{undefined},&h+i\notin\{-1,0,1\},\\
h+i,&h+i\in\{-1,0,1\},i\le0,\\
t+i-1,&h+i\in\{-1,0,1\},i>0.
\end{dcases}
```
According to this definition, we have a table of $d\circ e$ (rows for $d$ and columns for $e$):

<table><tbody><tr><th></th><th>BB</th><th>BH</th><th>BT</th><th>HH</th><th>HT</th><th>TT</th>
<tr><th>BB</th><td></td><td></td><td></td><td>BB</td><td>BB</td><td>BB</td></tr>
<tr><th>BH</th><td></td><td></td><td></td><td>BB</td><td>BH</td><td>HH</td></tr>
<tr><th>BT</th><td></td><td></td><td></td><td>BB</td><td>BT</td><td>TT</td></tr>
<tr><th>HH</th><td>BB</td><td>BH</td><td>BH</td><td>HH</td><td>HH</td><td>HH</td></tr>
<tr><th>HT</th><td>BB</td><td>BH</td><td>BT</td><td>HH</td><td>HT</td><td>TT</td></tr>
<tr><th>TT</th><td>HH</td><td>HT</td><td></td><td>TT</td><td></td><td></td></tr>
</tbody></table>

Generate the table
```ruby
Off = [-1, 0, 1]
Dep = Data.define :h, :t do
	def *((h, t)) = (h = map_offset h) && (t = map_offset t) && Dep[h, t]
	def map_offset(i) = (i + (i <= 0 ? h : t - 1) if Off.include? h + i)
	def to_s = [h, t].map(&{ -1 => ?B, 0 => ?H, 1 => ?T }).join
	def to_ary = [h, t]
end

all_deps = Off.product(Off).filter_map { |h, t| Dep[h, t] if h <= t }
puts '<table><tbody><tr><th></th>' + all_deps.map { "<th>#{it}</th>" }.join
all_deps.each { |d| puts "<tr><th>#{d}</th>" + all_deps.map { "<td>#{d * it}</td>" }.join + '</tr>' }
puts '</tbody></table>'
```
## Discrepancy in platform offsets of propagated dependencies

Now, however, the actual implementation of $d\circ e$ in Nixpkgs is:

https://github.com/NixOS/nixpkgs/blob/325ca495cd9977ffb2c443c8f1ae190837d61e22/pkgs/stdenv/generic/setup.sh#L739-L747

https://github.com/NixOS/nixpkgs/blob/325ca495cd9977ffb2c443c8f1ae190837d61e22/pkgs/stdenv/generic/setup.sh#L758-L763

https://github.com/NixOS/nixpkgs/blob/325ca495cd9977ffb2c443c8f1ae190837d61e22/pkgs/stdenv/generic/setup.sh#L777-L782

It is actually a different operation than $d\circ e$. I will denote it as $d\circ'e$, defined as
```math
(h,t)\circ'(h',t')\coloneqq\begin{dcases}
\mathrm{undefined},&f'_{h,t}(h')\notin\{-1,0,1\},\\
(f'_{h,t}(h'),f'_{h,t}(t')),&f'_{h,t}(h')\in\{-1,0,1\},
\end{dcases}\qquad
f'_{h,t}(i)\coloneqq\begin{dcases}
h+i,&i\le0,\\
t+i-1,&i>0.
\end{dcases}
```
The table of $d\circ'e$ is then:

<table><tbody><tr><th></th><th>BB</th><th>BH</th><th>BT</th><th>HH</th><th>HT</th><th>TT</th>
<tr><th>BB</th><td></td><td></td><td></td><td>BB</td><td>BB</td><td>BB</td></tr>
<tr><th>BH</th><td></td><td></td><td></td><td>BB</td><td>BH</td><td>HH</td></tr>
<tr><th>BT</th><td></td><td></td><td></td><td>BB</td><td>BT</td><td>TT</td></tr>
<tr><th>HH</th><td>BB</td><td>BH</td><td>BH</td><td>HH</td><td>HH</td><td>HH</td></tr>
<tr><th>HT</th><td>BB</td><td>BH</td><td>BT</td><td>HH</td><td>HT</td><td>TT</td></tr>
<tr><th>TT</th><td>HH</td><td>HT</td><td>HT</td><td>TT</td><td>TT</td><td>TT</td></tr>
</tbody></table>

Generate the table
```ruby
Off = [-1, 0, 1]
Dep = Data.define :h, :t do
	def *((h, t)) = (Dep[map_offset(h), map_offset(t)] if Off.include? map_offset h)
	def map_offset(i) = i + (i <= 0 ? h : t - 1)
	def to_s = [h, t].map(&{ -1 => ?B, 0 => ?H, 1 => ?T }).join
	def to_ary = [h, t]
end

all_deps = Off.product(Off).filter_map { |h, t| Dep[h, t] if h <= t }
puts '<table><tbody><tr><th></th>' + all_deps.map { "<th>#{it}</th>" }.join
all_deps.each { |d| puts "<tr><th>#{d}</th>" + all_deps.map { "<td>#{d * it}</td>" }.join + '</tr>' }
puts '</tbody></table>'
```
This will make some dependency propagation confusing. For example, according to documentation, $TT\circ HT$ is undefined, so `x` should not depend on `z` in the following example:
```nix
{ lib, stdenvNoCC, writeText }: let
  mkDummy = lib.extendMkDerivation {
    constructDrv = stdenvNoCC.mkDerivation;
    extendDrvArgs = finalAttrs: args: {
      dontUnpack = true;
      dontPatch = true;
      dontConfigure = true;
      dontBuild = true;
      dontInstall = true;
      strictDeps = true;
      preFixup = "mkdir $out";
      setupHook = writeText "setup-hook.sh" "echo \"$name -> ${finalAttrs.finalPackage.name}: $hostOffset,$targetOffset\"";
    };
  };

  x = mkDummy { name = "x"; depsTargetTarget = [ y ]; };
  y = mkDummy { name = "y"; propagatedBuildInputs = [ z ]; };
  z = mkDummy { name = "z"; };
in x
```
In the build logs, you will see `y -> z: 0,1`, `x -> y: 1,1`, and `x -> z: 1,1`, respectively meaning ${y\xrightarrow{HT}z}$, ${x\xrightarrow{TT}y}$, and ${x\xrightarrow{TT}z}$, matching $TT\circ'HT=TT$, different from what one would expect from the manual, which says $TT\circ HT$ is undefined.

## Non-associative propagation of platform offsets

Another problem with the current dependency propagation is that, neither $\circ$ nor $\circ'$ is associative, meaning in general we do not have $(c\circ d)\circ e=c\circ(d\circ e)$ or $(c\circ' d)\circ' e=c\circ'(d\circ' e)$. One example is $(BT\circ TT)\circ BB=HH$ but $BT\circ(TT\circ BB)=BB$. This makes the build logs of the following code not predictable by looking at the manual:
```nix
{ lib, stdenvNoCC, writeText }: let
  # mkDummy = same as before
  w = mkDummy { name = "w"; depsBuildTarget = [ x ]; };
  x = mkDummy { name = "x"; depsTargetTargetPropagated = [ y ]; };
  y = mkDummy { name = "y"; depsBuildBuildPropagated = [ z ]; };
  z = mkDummy { name = "z"; };
in w
```
We then have ${w\xrightarrow{BT\circ'TT\circ'BB}z}$, but without looking at the implementation in Nixpkgs, one cannot guess what type of dependency this is because $\circ'$ is not associative. Can you guess the answer? If you actually try to build it, the build logs tell you:
```math
y\xrightarrow{BB}z,\quad x\xrightarrow{HH}z,\quad x\xrightarrow{TT}y,\quad
w\xrightarrow{BT}x,\quad w\xrightarrow{HH}z,\quad w\xrightarrow{TT}y.
```
The answer is ${w\xrightarrow{HH}z}$, so we now know that $\circ'$ is left-associative. However, this is then inconsistent with ${w\xrightarrow{BT}x}$ and ${x\xrightarrow{HH}z}$ because $BT\circ'HH=BB\ne HH$, making everything break apart mathematically!

## Discrepancy in propagation types of propagated dependencies

Besides the discrepancy in propagation of platform offsets, there is also discrepancy in propagation types from the documented behavior and the implemented behavior of propagated dependencies. As per documented propagation rules explained before, if $x\rightarrow y$ and $y\hookrightarrow z$, then $x\hookrightarrow z$, meaning the dependency on $z$ will be propagated to dependents of $x$. The implementation in Nixpkgs is, however, that such dependency will not be propagated:

https://github.com/NixOS/nixpkgs/blob/325ca495cd9977ffb2c443c8f1ae190837d61e22/pkgs/stdenv/generic/setup.sh#L1209-L1239

Only direct propagated dependencies are serialized into `nix-support`, not including propagated dependencies of dependencies. Since `findInputs` only recursively looks into `nix-support`, it does not find propagated dependencies of dependencies:

https://github.com/NixOS/nixpkgs/blob/325ca495cd9977ffb2c443c8f1ae190837d61e22/pkgs/stdenv/generic/setup.sh#L784-L790

Therefore, if we slightly modify our previous example of chained dependencies between four packages $w,x,y,z$ to be $w\rightarrow x\rightarrow y\hookrightarrow z$, then we will not see $w\rightarrow z$ despite what the documented behavior suggests:
```nix
{ lib, stdenvNoCC, writeText }: let
  # mkDummy = same as before
  w = mkDummy { name = "w"; depsBuildTarget = [ x ]; };
  x = mkDummy { name = "x"; depsTargetTarget = [ y ]; };
  y = mkDummy { name = "y"; depsBuildBuildPropagated = [ z ]; };
  z = mkDummy { name = "z"; };
in w
```
The build logs of $w$ in the above Nix code only has ${w\xrightarrow{BT}x}$ but not dependencies on packages other than $x$.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/602257
