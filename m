From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/14] libselinux: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 03:41:36 +0000
Message-ID: <606769.patch.1337637a92a6@nixpkgs.nixlore.dev>
In-Reply-To: <606769@nixpkgs.nixlore.dev>
References: <606769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606769/commits/1337637a92a6e4b36b6458b930606891b31229f3
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit fed7752f873ca6cdf90e6394b519ef708557b64c)
---
 pkgs/by-name/li/libselinux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index 9615d7a588d4..e42c08169993 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -17,7 +17,7 @@ assert enablePython -> swig != null && python3 != null && !stdenv.hostPlatform.i
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libselinux";
-  version = "3.11";
+  version = "3.12.1";
   inherit (libsepol) se_url;
 
   outputs = [
@@ -29,8 +29,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional enablePython "py";
 
   src = fetchurl {
-    url = "${finalAttrs.se_url}/${finalAttrs.version}/libselinux-${finalAttrs.version}.tar.gz";
-    hash = "sha256-c9QZxuIOh0rapAGTcsvQl+7PTSduE/J+xeZ9NcC9IDw=";
+    url = "${finalAttrs.se_url}/v${finalAttrs.version}/libselinux-${finalAttrs.version}.tar.gz";
+    hash = "sha256-pIagcee6yQNKDEBte1CUCy9/Uevqlah1++2KGKwcGtw=";
   };
 
   nativeBuildInputs = [
