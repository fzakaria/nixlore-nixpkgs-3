From: "David McKay" <rawkode@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Use substitueInPlace to remove unneeded gksu
Date: Tue, 11 Dec 2018 14:45:35 +0000
Message-ID: <51871.patch.1589672ee07c@nixpkgs.nixlore.dev>
In-Reply-To: <51871@nixpkgs.nixlore.dev>
References: <51871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51871/commits/1589672ee07cfcf33356b4fbf960e01aa0741a63
X-GitHub-Login: rawkode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/bibata-cursors/default.nix | 7 +------
 1 file changed, 1 insertion(+), 6 deletions(-)

diff --git a/pkgs/data/icons/bibata-cursors/default.nix b/pkgs/data/icons/bibata-cursors/default.nix
index dd998a2950ff..1c06a80ddc59 100644
--- a/pkgs/data/icons/bibata-cursors/default.nix
+++ b/pkgs/data/icons/bibata-cursors/default.nix
@@ -11,14 +11,9 @@ stdenv.mkDerivation rec {
     sha256 = "14gvpjp4gv0m59qr8wls7xs5yjx5llldyzack5kg5cg2mzk2nsml";
   };
 
-  shellHook = ''
-    gksu () {
-      $@
-    }
-  '';
-
   postPatch = ''
     patchShebangs .
+    substituteInPlace build.sh --replace "gksu " ""
   '';
 
   buildInputs  = [
