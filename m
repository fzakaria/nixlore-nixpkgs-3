From: "Morgan Jones" <me@numin.it>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/13] libselinux: 3.11 -> 3.12.1
Date: Thu, 24 Dec 2026 02:22:45 +0000
Message-ID: <606748.patch.fed7752f873c@nixpkgs.nixlore.dev>
In-Reply-To: <606748@nixpkgs.nixlore.dev>
References: <606748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606748/commits/fed7752f873ca6cdf90e6394b519ef708557b64c
X-GitHub-Login: numinit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224022245.XoJEszraLAnTW8krSlSM7Q-W_v0-Rl1LdsJZeF41BXE@z>

---
 pkgs/by-name/li/libselinux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libselinux/package.nix b/pkgs/by-name/li/libselinux/package.nix
index e628f0486a38..df6067e6e728 100644
--- a/pkgs/by-name/li/libselinux/package.nix
+++ b/pkgs/by-name/li/libselinux/package.nix
@@ -18,7 +18,7 @@ assert enablePython -> swig != null && python3 != null && !stdenv.hostPlatform.i
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libselinux";
-  version = "3.11";
+  version = "3.12.1";
   inherit (libsepol) se_url;
 
   outputs = [
@@ -30,8 +30,8 @@ stdenv.mkDerivation (finalAttrs: {
   ++ lib.optional enablePython "py";
 
   src = fetchurl {
-    url = "${finalAttrs.se_url}/${finalAttrs.version}/libselinux-${finalAttrs.version}.tar.gz";
-    hash = "sha256-c9QZxuIOh0rapAGTcsvQl+7PTSduE/J+xeZ9NcC9IDw=";
+    url = "${finalAttrs.se_url}/v${finalAttrs.version}/libselinux-${finalAttrs.version}.tar.gz";
+    hash = "sha256-pIagcee6yQNKDEBte1CUCy9/Uevqlah1++2KGKwcGtw=";
   };
 
   nativeBuildInputs = [
