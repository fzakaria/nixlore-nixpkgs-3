From: "angerman" <angerman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: flip arguments in `haskell.lib`
Date: Fri, 16 Mar 2018 14:45:51 +0000
Message-ID: <37177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/37177
X-GitHub-Login: angerman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I'm running into this over and over again when working with haskell packages.
Many of the non-binary functions in pkgs/development/haskell-modules/lib.nix are of
the form
```
<verb><property(s)> = drv: x: ...
```
e.g. `enableCabalFlags` or `addExtraLibraries`.

This ends up as
```
enableCabalFlag (addExtraLibrary (dontHaddock (disableSharedLibraries myPackage)) someOtherPackage) "someFlag")
```
I'd rather we flip the arguments. That way currying them would work better as well.
```
enableCabalFlag "someFlag" (addExtraLibrary someOtherPackage (dontHaddock (disableSharedLibraries myPackage)))))
```
Another point to me is that this keeps the "do" and "what" together, which makes
reading this (especially when it get's a more complicated) much easier.

Yes, I'm aware this would be a breaking change.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/37177
