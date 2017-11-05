From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] treewide: Introduce stdenv.cc.bintools
Date: Sun, 05 Nov 2017 21:31:40 +0000
Message-ID: <30549.c342007427@nixpkgs.nixlore.dev>
In-Reply-To: <30549@nixpkgs.nixlore.dev>
References: <30549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30549#issuecomment-342007427
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

# Poll: `targetPackages.stdenv.bintools` vs `targetPlatform`-determined `binutils`

OK, there's two ways to get things done, and I need everyone's help to decide which is best. I'm hoping to merge by the end of **Wednesday, Novermber 7**, so please way in quick!

For context, `buildPackages` is the package set for resolving build-time dependencies, and `targetPackages` is the package set for resolving "emit-time" dependencies. [For those who didn't see my informal talk, "emit time" is the sort of made-up concept for the run time of packages produced by the current package/stage (assume are are talking about compilers. It is the dual of build time.] When not doing cross builds, rest assured these are all the same, so please just assume cross compilation / they are not the same for evaluation the options.

The 3 package sets mean that if you need a build tool, you use `buildPackages.foo`, and if you need the same thing at run-time, you use just plain `foo` or `pkgs.foo`, and if you need it at emit time, you use `targetPackages.foo`. Alternatively, due to my crazy splicing stuff, if you put plain `foo` in `nativeBuildInputs` it will automatically resolve the `buildPackages` one. 

Stdenv is handled weirdly here, not like other packages. (Indeed, I wish it weren't a derivation, in order to not raise false expectations). stdenv is a *build*-time dep of the packages in the same stage as it, not run-time one like the other packages. that means that `pkgs.foo` is built with `pkgs.stdenv`, `buildPackages.foo` is built with `buildPackages.stdenv`, and `targetPackages.foo` is built with `targetPackages.stdenv`. That means `stdenv.cc` is likely to be `buildPackages.gcc` or `buildPackages.clang`, *not* `pkgs.gcc` or `pkgs.clang`; any derivation 
Because of this weirdness, no such splicing happens for the `stdenv`---`buildPackages.stdenv` or `targetPackages.stdenv` must be used explicitly.

## Option 1: `targetPackages.stdenv.bintools`

This is what this PR does currently for run-time dependencies. Since the next stage draws the stdenv derivations from *its* previous stages, this means that this value is probably equal to `pkgs.clang` or `pkgs.gcc`. However, if the next stage is customized to use some non-standard tools, this will change the run-time deps of this stage's packages to respect that.

### Pros

- Correctness, arguably GHC should be baked to use ICC or whatever the next stage chooses

### Cons

- Cache misses: maybe those run-time deps don't matter, in which case it would be nicer to just use the cached build with the default

- Potential for cycles / infinite recursion: It's much nicer for stages to only depend on themselves or the previous stage, which rules out inter-stage infinite recursion by construction


## Option 2: `targetPlatform`-determined `binutils`

Make `cc` and `bintools` attributes in the stage, using the stage's `targetPlatform` to pick sane default tools. Splicing *would* work for these attributes, but `buildPackages.cc` need not match `stdenv.cc` (likewise for `buildPackages.bintools` for `stdenv.cc.bintools`), and `cc` also need not match `targetPackages.stdenv.cc` (likewise for `bintools` and  `targetPackages.stdenv.cc.bintools`).

### Pros

 - Cache hits: Since deps aren't affected by the next stage's stdenv, will always hit cache

 - No extra infinite recursion footgun: `targetPackages` is a nice datum, finite, and fully serializable as JSON.

### Cons

-  Correctness: reverse of argument from before

- `buildPackages.cc` or `buildPackages.binutils` should never be used: otherwise there is no point of the stdenv! But there's no good way to enforce this without doing splicing for native builds, but this is prohibitively costly. [We skip splicing today since `pkgs == buildPackages == targetPackages` in the native case; Adding warnings, adding errors, or removing attributes would break those equalities.]
