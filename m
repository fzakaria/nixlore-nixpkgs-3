From: "Millian Poquet" <millian.poquet@inria.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] simgrid: fetchgit -> fetchFromGitLab
Date: Mon, 13 May 2019 17:22:11 +0000
Message-ID: <61462.patch.aa29b79e8a2c@nixpkgs.nixlore.dev>
In-Reply-To: <61462@nixpkgs.nixlore.dev>
References: <61462@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61462/commits/aa29b79e8a2c8ff7b51fb3ae801f4f19ff159d48
X-GitHub-Login: mpoquet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/misc/simgrid/default.nix | 13 ++++++++-----
 1 file changed, 8 insertions(+), 5 deletions(-)

diff --git a/pkgs/applications/science/misc/simgrid/default.nix b/pkgs/applications/science/misc/simgrid/default.nix
index e04b8da980bb..43b6f294cdce 100644
--- a/pkgs/applications/science/misc/simgrid/default.nix
+++ b/pkgs/applications/science/misc/simgrid/default.nix
@@ -1,4 +1,4 @@
-{ stdenv, fetchgit, cmake, perl, python3, boost, valgrind
+{ stdenv, fetchFromGitLab, cmake, perl, python3, boost, valgrind
 # Optional requirements
 # Lua 5.3 needed and not available now
 #, luaSupport ? false, lua5
@@ -17,13 +17,16 @@ let
 in
 
 stdenv.mkDerivation rec {
-  name = "simgrid-${version}";
+  pname = "simgrid";
   version = "3.22.2";
+  name = "${pname}-${version}";
 
-  src = fetchgit {
-    url = "https://framagit.org/simgrid/simgrid.git";
+  src = fetchFromGitLab {
+    domain = "framagit.org";
+    owner = pname;
+    repo = pname;
     rev = "v${version}";
-    sha256 = "13gm9c66dvlnz3dnzv688h1063ngz96d3pflj102x38kz4akbhms";
+    sha256 = "02zzivp3k7n2yvlr79p9kapzxpxq9x4x7jf2vrkpkwnssv4f9b4p";
   };
 
   nativeBuildInputs = [ cmake perl python3 boost valgrind ]
