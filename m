From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pkgs.xorg should use newScope
Date: Sun, 27 May 2018 22:11:12 +0000
Message-ID: <41154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41154
X-GitHub-Login: cleverca22
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
it is basically imposible to override things like `pkgs.xorg.libX11` because things like `xorg.libXrandr` refer to it within a `rec {` set

if it was redone like this:
```
let
  packages = self: {
    libX11 = self.callPackage .... {};
    libXrandr = self.callPackage ... {};
  };
in pkgs.lib.makeScope pkgs.newScope packages
```
then you can more easily refer to other packages within that set, and it can also support `xorg = pkgs.xorg.overrideScope` to insert overrides into it

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41154
