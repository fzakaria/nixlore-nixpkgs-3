From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Standardize all-packages.nix arguments and stdenv attributes
Date: Mon, 11 Apr 2016 20:22:29 +0000
Message-ID: <10874.c208542996@nixpkgs.nixlore.dev>
In-Reply-To: <10874@nixpkgs.nixlore.dev>
References: <10874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/10874#issuecomment-208542996
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ok so thoughts so far:
- I don't know what `bootStdenv` is, but if it should go away. less concepts is probably better here. From its 3 occurrences in `all-packages.nix`, it is just being propagated back to itself, so it's almost ready to be purged from there.
- There should be a `hostSystem` and `targetSystem` flags. `hostSystem` is basically `crossSystem` _when cross-compiling_, `targetSystem` is a current (IMO mis)use of `crossSystem` where we use it to configure the tools which will be used in the cross stdenv (gccCross, binutilsCross).
  - Besides the fact that it better conveys intent, I want this so it's possible to get a set of native pkgs configured to build for the current target, without setting up a cross-compiling stdenv / cross-compiled pkg set.
- I think my idea from before can be bailed out:
  - `nativeDrv` and `crossDrv` is always a bad idea because it implies that the set of packages is the same on both platforms, and it is too easy to forget which to use with e.g. `${myPkg}` in a string. But for the time being we need to keep it. At least, there should be a warning when it falls back on the default because one isn't chosen.
  - `(propigated)(native)buildInputs` (modulo case) can all be deprecated, instead there can be just `deps` and `propagatedDeps`. These two new ones will assert that anything given them does not have any `crossDrv` `nativeDrv` attrs (i.e. the right one has been selected).
  - `nativeDrv` can just select the package from the `targetSystem != null` native package set I described earlier. Actually, it should assert that this is the same as today's `nativeDrv` while we transition, as I believe this will allow us to catch tons of broken packages. 
  - There _can_ be a new `callPackageDuo` where one gives a _two_ arg function taking separate a set of native and cross deps. This exists side by side with the old `callPackage` so their is no backwards compat issue.
- #4855 offsers some good inspiration:
  - Packages can issue a warning if they are used in an unintended way (cross deps on build tools, native deps on libraries). since `nativeDrv` is taken from the `targetSystem != null` package set, we won't trip the warning (or rather the assert I proposed would trip it, but maybe it can squelch the output).
  - There _can_ be a `callPackageNg` which given a single set of packages, selects the default variant (same mechanism as warning). Note this naturally goes well with `deps` and `propagatedDeps` too.
