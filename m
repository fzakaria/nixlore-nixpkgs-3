From: =?utf-8?q?Benno_F=C3=BCnfst=C3=BCck?= <benno.fuenfstueck@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] fixup! haskell-modules: split off nix-specific overrides and common ones
Date: Thu, 02 Feb 2017 16:22:30 +0000
Message-ID: <22378.patch.7c9bd0b25b53@nixpkgs.nixlore.dev>
In-Reply-To: <22378@nixpkgs.nixlore.dev>
References: <22378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22378/commits/7c9bd0b25b5362bd0fb3c6c553420229c1167c64
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 948908578c93..0924431770d9 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -784,6 +784,7 @@ self: super: {
     # that's related to builds with shared libraries enabled. It would be great
     # if someone who knows a thing or two about Idris could look into this.
     preBuild = "export LD_LIBRARY_PATH=$PWD/dist/build:$LD_LIBRARY_PATH";
+    doCheck = false;
   });
 
   # https://github.com/bos/math-functions/issues/25
