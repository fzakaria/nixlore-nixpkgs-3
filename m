From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Mon, 17 Feb 2020 07:18:44 +0000
Message-ID: <79877.c586850108@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-586850108
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Isn't `callPackage` a thing we can get rid of?
This works fine:
```
> import ./foo.nix pkgs      
error: anonymous function at /home/user/h/nixpkgs/foo.nix:1:1 called without required argument 'qux', at (string):1:1
```

Is there any reason to use reflection and `intersectAttrs`, other than
 - having a bunch of function definitions without `{ , ... }`
 - possibly improved performance when `callPackage x { someOverride = y; }` is used

Both of these seem solvable.
Most `callPackage` invocations don't seem to have overrides, so shallow copying `pkgs` only a few times shouldn't be a problem and it does save many `intersectAttrs` calls + allocations.

What we get in returns is better error messages as implemented in Nix. We want to have it there for the general case of attrset invocations anyway. Furthermore, we simplify Nixpkgs by getting rid of needless use of reflection and we get the same behavior as with the module system, which also requires `...`.

Also we can replace this entire nix pill https://nixos.org/nixos/nix-pills/callpackage-design-pattern.html by a footnote about how laziness is working really well. No need to waste people's time on legacy.

Please correct me if I'm wrong :)

EDIT (Nov 13): I'll abuse this comment to keep notes. First of all thanks for clarifying the relevance of `makeOverridable` in `callPackage`, so we probably only want to get rid of `intersectAttrs`-related aspects of `callPackage`. Apparently nobody here cross-compiles, because cross compilation changes `callPackage` to do its splicing magic. I haven't really looked into that yet (trying to avoid rabbit holes when I'm in one) but I do not think it relies on the `intersectAttrs` bits.
