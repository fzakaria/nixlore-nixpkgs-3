From: "Gliczy" <gliczy.h@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] uzdoom: 5.0.3 -> 5.0.4
Date: Fri, 18 Dec 2026 16:06:46 +0000
Message-ID: <604271.patch.9fce7954f42c@nixpkgs.nixlore.dev>
In-Reply-To: <604271@nixpkgs.nixlore.dev>
References: <604271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604271/commits/9fce7954f42c6799cab2089027a595efe21eacdc
X-GitHub-Login: Gliczy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/uz/uzdoom/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/uz/uzdoom/package.nix b/pkgs/by-name/uz/uzdoom/package.nix
index e0ffd34ab2e8..bdd9fc536295 100644
--- a/pkgs/by-name/uz/uzdoom/package.nix
+++ b/pkgs/by-name/uz/uzdoom/package.nix
@@ -26,7 +26,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "uzdoom";
-  version = "5.0.3";
+  version = "5.0.4";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -35,7 +35,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "UZDoom";
     repo = "UZDoom";
     tag = finalAttrs.version;
-    hash = "sha256-0BWq/Og4E/yoaIYJLVSMVq1DkVP+UQFX7hjlKcGWGUs=";
+    hash = "sha256-+6+i6mUQr+zrA+dy/g86NqAVJtye4kKs0ALI+55ceHg=";
   };
 
   outputs = [ "out" ] ++ lib.optionals stdenv.hostPlatform.isLinux [ "doc" ];
@@ -43,6 +43,7 @@ stdenv.mkDerivation (finalAttrs: {
   postPatch = ''
     substituteInPlace cmake/UpdateRevision.cmake \
       --replace-fail "unknown" "${finalAttrs.src.tag}"
+    substituteInPlace cmake/gitinfo.h.in --replace-fail "@Timestamp@" "1980-01-01"
   '';
 
   nativeBuildInputs = [
