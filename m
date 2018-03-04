From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel-headers: fix asm symlinks
Date: Sun, 04 Mar 2018 18:30:05 +0000
Message-ID: <36302.patch.f6258768d558@nixpkgs.nixlore.dev>
In-Reply-To: <36302@nixpkgs.nixlore.dev>
References: <36302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36302/commits/f6258768d55898cf0422f10d7a1623d234e61685
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/kernel-headers/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/kernel-headers/default.nix b/pkgs/os-specific/linux/kernel-headers/default.nix
index 8107f7d96575..5e7634dc2833 100644
--- a/pkgs/os-specific/linux/kernel-headers/default.nix
+++ b/pkgs/os-specific/linux/kernel-headers/default.nix
@@ -41,8 +41,8 @@ let
 
     # !!! hacky
     fixupPhase = ''
-      ln -s asm $out/include/asm-$platform
-      if test "$platform" = "i386" -o "$platform" = "x86_64"; then
+      ln -s asm $out/include/asm-$ARCH
+      if test "$ARCH" = "i386" -o "$ARCH" = "x86_64"; then
         ln -s asm $out/include/asm-x86
       fi
     '';
