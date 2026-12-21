From: "Svenum" <s.ziegler@holypenguin.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tail-tray: 0.2.36 -> 0.2.38
Date: Mon, 21 Dec 2026 11:51:23 +0000
Message-ID: <605471.patch.a4b3a417e7f9@nixpkgs.nixlore.dev>
In-Reply-To: <605471@nixpkgs.nixlore.dev>
References: <605471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605471/commits/a4b3a417e7f9dd6f5670f33f9870f131b72df1c5
X-GitHub-Login: Svenum
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ta/tail-tray/package.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ta/tail-tray/package.nix b/pkgs/by-name/ta/tail-tray/package.nix
index 3b2a8e7940ea..6de99af3f54a 100644
--- a/pkgs/by-name/ta/tail-tray/package.nix
+++ b/pkgs/by-name/ta/tail-tray/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "tail-tray";
-  version = "0.2.36";
+  version = "0.2.38";
 
   src = fetchFromGitHub {
     owner = "SneWs";
     repo = "tail-tray";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J6UpyhNT46Hi7lN9dPjr8UR2pJCdbMF3eFSplbk4oMk=";
+    hash = "sha256-F4HLj5p/z1POx2KXrhQqUTohkXd6L1Yl/PxEvNwHyuM=";
   };
 
   nativeBuildInputs = with kdePackages; [
@@ -29,6 +29,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   buildInputs = with kdePackages; [
     qtbase
+    qtsvg
     davfs2
     knotifyconfig
   ];
