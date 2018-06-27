From: "Leon Schuermann" <leon.git@is.currently.online>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] libvmi: Use version tag as git revision
Date: Wed, 27 Jun 2018 22:44:52 +0000
Message-ID: <42683.patch.5d3d84b74f1f@nixpkgs.nixlore.dev>
In-Reply-To: <42683@nixpkgs.nixlore.dev>
References: <42683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42683/commits/5d3d84b74f1f9ac20da15aac1d33c399ab39027a
X-GitHub-Login: lschuermann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libvmi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libvmi/default.nix b/pkgs/development/libraries/libvmi/default.nix
index 1eb3e1a15d65..41b0f539d2b9 100644
--- a/pkgs/development/libraries/libvmi/default.nix
+++ b/pkgs/development/libraries/libvmi/default.nix
@@ -19,12 +19,12 @@ with stdenv.lib;
 
 stdenv.mkDerivation rec {
   name = "libvmi-${version}";
-  version = "0.12";
+  version = "0.12.0";
 
   src = fetchFromGitHub {
     owner = "libvmi";
     repo = "libvmi";
-    rev = "6934e8a4758018983ec53ec791dd14a7d6ac31a9";
+    rev = "v${version}";
     sha256 = "0wbi2nasb1gbci6cq23g6kq7i10rwi1y7r44rl03icr5prqjpdyv";
   };
 
