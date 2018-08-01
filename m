From: "mnacamura" <mnacamura@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Export buildRPackage
Date: Wed, 01 Aug 2018 05:46:13 +0000
Message-ID: <44290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44290
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I often make a local R package and use it with nix. To do this, every time I have to do something like
```
let
  buildRPackage = callPackage <nixpkgs/pkgs/development/r-modules/generic-builder.nix> {
    inherit (darwin.apple_sdk.frameworks) Cocoa Foundation;
  };
in
buildRPackage {
  name = "foo";
  src = ./.;
  ...
}
```
So I think it is convenient if `buildRPackage` in `pkgs/development/r-modules/default.nix` is exported.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44290
