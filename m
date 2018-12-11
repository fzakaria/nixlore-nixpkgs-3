From: "David McKay" <rawkode@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Use NativeBuildInputs
Date: Tue, 11 Dec 2018 14:45:36 +0000
Message-ID: <51871.patch.25d9ce2360b4@nixpkgs.nixlore.dev>
In-Reply-To: <51871@nixpkgs.nixlore.dev>
References: <51871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51871/commits/25d9ce2360b4b11057e67b201a91a8ec154347a9
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/bibata-cursors/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/icons/bibata-cursors/default.nix b/pkgs/data/icons/bibata-cursors/default.nix
index 1c06a80ddc59..ce7bb11522ba 100644
--- a/pkgs/data/icons/bibata-cursors/default.nix
+++ b/pkgs/data/icons/bibata-cursors/default.nix
@@ -1,4 +1,4 @@
-{ fetchFromGitHub, gksu, inkscape, stdenv, xcursorgen }:
+{ fetchFromGitHub, gnome-themes-extra, inkscape, stdenv, xcursorgen }:
 
 stdenv.mkDerivation rec {
   name = "bibata-cursors-${version}";
@@ -16,8 +16,8 @@ stdenv.mkDerivation rec {
     substituteInPlace build.sh --replace "gksu " ""
   '';
 
-  buildInputs  = [
-    gksu
+  nativeBuildInputs  = [
+    gnome-themes-extra
     inkscape
     xcursorgen
   ];
