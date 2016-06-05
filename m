From: "dvc94ch" <dvc94ch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Both gccCrossStageStatic and gccCrossStageFinal don't build
Date: Sun, 05 Jun 2016 19:36:32 +0000
Message-ID: <16014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/16014
X-GitHub-Login: dvc94ch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

gccCrossStageStatic complains about infinite recursion and can be worked around with this patch:
``` diff
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 17a1c1d..3a72618 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -4240,6 +4240,8 @@ in
         langCC = false;
         libcCross = libcCross1;
         enableShared = false;
+        gettext = null;
+        libelf = null;
       });
       libc = libcCross1;
       binutils = binutilsCross;
```
gccCrossStageFinal fails with unrecognized file format when attempting to strip debug symbols. I think this commit is https://github.com/NixOS/nixpkgs/commit/d5bb6a1f9c0c099738a37ce2e923cd71d85b5145 the problem. Still testing, will take a while to verify.
### Steps to reproduce
``` nix
with import <nixpkgs> {};

let
  pkgsCross = import <nixpkgs> {
    inherit system;
    crossSystem = rec {
      config = "armv7l-unknown-linux-gnueabi";
      bigEndian = false;
      arch = "arm";
      float = "hard";
      fpu = "vfpv3-d16";
      withTLS = true;
      libc = "glibc";
      platform = platforms.armv7l-hf-multiplatform;
      openssl.system = "linux-generic32";
      inherit (platform) gcc;
    };
  };
in
stdenv.mkDerivation rec {
    name = "gcc-arm";
    buildInputs = [ pkgsCross.gccCrossStageFinal ];
}
```
## Technical details
- System: 16.09pre84674.fbde3a7 (Flounder)
- Nix version: nix-env (Nix) 1.11.2
- Nixpkgs version: "16.09pre84674.fbde3a7"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/16014
