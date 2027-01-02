From: =?utf-8?q?Vladim=C3=ADr_=C4=8Cun=C3=A1t?= <v@cunat.cz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "rgp: use old patchelf to fix build"
Date: Sat, 02 Jan 2027 07:01:54 +0000
Message-ID: <610462.patch.f876516c0db1@nixpkgs.nixlore.dev>
In-Reply-To: <610462@nixpkgs.nixlore.dev>
References: <610462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610462/commits/f876516c0db16a517a905cf791198705e74f89ba
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/rg/rgp/package.nix | 11 -----------
 1 file changed, 11 deletions(-)

diff --git a/pkgs/by-name/rg/rgp/package.nix b/pkgs/by-name/rg/rgp/package.nix
index 1c1a941735ec..eb0e8b81522d 100644
--- a/pkgs/by-name/rg/rgp/package.nix
+++ b/pkgs/by-name/rg/rgp/package.nix
@@ -3,7 +3,6 @@
   stdenv,
   makeWrapper,
   fetchurl,
-  patchelf,
   autoPatchelfHook,
   dbus,
   directx-shader-compiler,
@@ -42,16 +41,6 @@ stdenv.mkDerivation {
 
   nativeBuildInputs = [
     makeWrapper
-    #FIXME: avoid pulling explicit patchelf after resolving https://github.com/NixOS/patchelf/pull/672
-    (patchelf.overrideAttrs (
-      finalAttrs: previousAttrs: {
-        version = "0.15.2";
-        src = fetchurl {
-          url = "https://github.com/NixOS/patchelf/releases/download/${finalAttrs.version}/patchelf-${finalAttrs.version}.tar.bz2";
-          hash = "sha256-F3RfVkFZyOIo/EEtplogSLhGxLa0Igt3y/IkFuAvLXw=";
-        };
-      }
-    ))
     autoPatchelfHook
   ];
 
