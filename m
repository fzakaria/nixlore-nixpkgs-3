From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] trilium: move icon fetch attribute into derivation, un-hoist 'version'
Date: Sat, 02 Feb 2019 02:42:26 +0000
Message-ID: <55069.patch.217c69dcd0e4@nixpkgs.nixlore.dev>
In-Reply-To: <55069@nixpkgs.nixlore.dev>
References: <55069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55069/commits/217c69dcd0e49ac9b356fd3be35476d1927b29d7
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/office/trilium/default.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/applications/office/trilium/default.nix b/pkgs/applications/office/trilium/default.nix
index 0fcf0c1652bd..c09f78cf873b 100644
--- a/pkgs/applications/office/trilium/default.nix
+++ b/pkgs/applications/office/trilium/default.nix
@@ -10,8 +10,16 @@ let
     desktopName = "Trilium Notes";
     categories = "Office";
   };
+
+in stdenv.mkDerivation rec {
+  name = "trilium-${version}";
   version = "0.28.3";
 
+  src = fetchurl {
+    url = "https://github.com/zadam/trilium/releases/download/v${version}/trilium-linux-x64-${version}.tar.xz";
+    sha256 = "0bg7fzb0drw6692hcskiwwd4d9s9547cqp3m1s4qj0y7ca3wrx8r";
+  };
+
   # Fetch from source repo, no longer included in release.
   # (they did special-case icon.png but we want the scalable svg)
   # Use the version here to ensure we get any changes.
@@ -20,14 +28,6 @@ let
     sha256 = "1rgj7pza20yndfp8n12k93jyprym02hqah36fkk2b3if3kcmwnfg";
   };
 
-in stdenv.mkDerivation rec {
-  name = "trilium-${version}";
-  inherit version;
-
-  src = fetchurl {
-    url = "https://github.com/zadam/trilium/releases/download/v${version}/trilium-linux-x64-${version}.tar.xz";
-    sha256 = "0bg7fzb0drw6692hcskiwwd4d9s9547cqp3m1s4qj0y7ca3wrx8r";
-  };
 
   nativeBuildInputs = [
     autoPatchelfHook
