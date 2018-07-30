From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Add pkgs.overrideWithScope
Date: Mon, 30 Jul 2018 18:17:35 +0000
Message-ID: <44196.c408960391@nixpkgs.nixlore.dev>
In-Reply-To: <44196@nixpkgs.nixlore.dev>
References: <44196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44196#issuecomment-408960391
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314
The problem with the idiom you are suggesting is that users of a given sub-set of packages will have to know about the `injectOverride` function, and know when to use it.  As opposed to `overrideWithScope` which would only be required at the creation/cloning of the sub-set.

(Also this should always be `super.callPackage`)

Honestly, if post-processing of Nixpkgs was an option, and every package would use `callPackage` (which is far from being the case), then we could make the `callPackage` function return a functor like object which is derived into a derivation only after going through the Nixpkgs fix-point, and thus we could go with just the following:
```nix
import <nixpkgs> { overlays = [
  # Add an interpreter and its package set.
  (self: super: 
  let interpreterPackages = {
      foo = super.callPackage ./pkgs/interpreter/foo { /* interpreter libxml */ };
      bar = super.callPackage ./pkgs/interpreter/bar { /* interpreter foo */ };
      baz = super.callPackage ./pkgs/interpreter/baz { /* interpreter foo bar qt */ };
      qux = super.callPackage ./pkgs/interpreter/qux { /* interpreter bar baz */ };
    };
  in
  rec {
    interpreter27 = super.callPackage ./pkgs/interpreter_27.nix {};
    interpreter35 = super.callPackage ./pkgs/interpreter_35.nix {};
    interpreter27Packages = { interpreter = interpreter27; } // interpreterPackages;
    interpreter35Packages = { interpreter = interpreter35; } // interpreterPackages;
  })
  # Change a package dependency. Like any ordinary package, as opposed as today.
  (self: super: {
    interpreter27Packages = super.interpreter27Packages // {
      # Will change foo within bar, baz, qux (as expected).
      foo = super.interpreter27Packages.foo.override { libxml = null; };
    };
  })
  # Duplicate a package set with a custom interpreter.
  (self: super: {
    interpreter27ProfilePackages = super.interpreter27Packages // {
      interpreter = super.interpreter27.override { withProfiler = true; };
    });
  })
]; }
```
As the scope would be determine by the location of the package within Nixpkgs.  But this future is not yet there, because not every package uses `callPackage`, and not every dependency comes from `self`.
