From: "shimun" <shimun@shimun.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] etesync-dav: update to 0.37.0
Date: Thu, 17 Dec 2026 18:29:54 +0000
Message-ID: <603878.patch.98432f0185f9@nixpkgs.nixlore.dev>
In-Reply-To: <603878@nixpkgs.nixlore.dev>
References: <603878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603878/commits/98432f0185f98f01da0cb031b0891563644a7726
X-GitHub-Login: shimunn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/et/etesync-dav/package.nix | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/et/etesync-dav/package.nix b/pkgs/by-name/et/etesync-dav/package.nix
index 980b8fa8cb2f..1e1082e894b8 100644
--- a/pkgs/by-name/et/etesync-dav/package.nix
+++ b/pkgs/by-name/et/etesync-dav/package.nix
@@ -16,22 +16,17 @@ let
 in
 pythonPackages.buildPythonApplication (finalAttrs: {
   pname = "etesync-dav";
-  version = "0.35.1";
+  version = "0.37.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "etesync";
     repo = "etesync-dav";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y4BhU2kSn+RWqc5+pJQFhbwfat9cMWD0ED0EXJp25cY=";
+    hash = "sha256-6QH0ps/lQ25V5Z2QSg3onYtd7mQnDHVz+oEss6b8wzg=";
   };
 
-  patches = [
-    # https://github.com/etesync/etesync-dav/pull/365
-    ./radicale-3-6-compat.patch
-  ];
-
-  build-system = with pythonPackages; [ setuptools ];
+  build-system = with pythonPackages; [ setuptools hatchling ];
 
   pythonRelaxDeps = [ "radicale" ];
 
