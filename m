From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: julia: wrong compiler?
Date: Mon, 22 Jan 2018 17:47:24 +0000
Message-ID: <34135.c359506504@nixpkgs.nixlore.dev>
In-Reply-To: <34135@nixpkgs.nixlore.dev>
References: <34135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34135#issuecomment-359506504
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmm, having troubles reproducing, in the future please provide a bit more information (see the issue template for easy way to generate this with `nix-info`).

How did you get julia 0.6.0?

* On latest 17.09 channel:
  * default for julia is 0.4.7 (`julia`)
  * Julia 0.5 is available as `julia_05`
   * `julia-git` is marked as broken-- no 0.6 here.
* On latest unstable:
  * default for julia is `0.6.2` (not `0.6.0`)
  * **it appears `julia-git` is `0.6.0`?**

Building `julia-git` presently, we'll see if I see the same problem (I expect so).

In the meantime, how about switching to a stable julia release, presumably with improvements and fixes?  Using julia 0.6.2 (available from the binary cache, hooray!) I don't see the error you're experiencing.

Depending on how you installed `julia`, and your system setup, something like one of the following should do the trick:

```
$ nix-env -u -A nixpkgs.julia
```
or
```
$ nix-env -u -A nixos.julia
```
or, I guess:
```
$ nix-env -u julia
```

Hope this helps, good luck!
