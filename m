From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] luajit: declare lua in propagatedBuildInputs, remove from osrm-backend's buildInputs
Date: Tue, 17 Mar 2015 22:18:40 +0000
Message-ID: <6867.patch.5a45003800d0@nixpkgs.nixlore.dev>
In-Reply-To: <6867@nixpkgs.nixlore.dev>
References: <6867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6867/commits/5a45003800d0aa9a2546ae0f3658eef1f1ceeccd
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/luabind/default.nix | 2 ++
 pkgs/servers/osrm-backend/default.nix          | 2 +-
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/luabind/default.nix b/pkgs/development/libraries/luabind/default.nix
index 5afbb71ab65b..edb914123e17 100644
--- a/pkgs/development/libraries/luabind/default.nix
+++ b/pkgs/development/libraries/luabind/default.nix
@@ -12,6 +12,8 @@ stdenv.mkDerivation rec {
 
   buildInputs = [ boost-build lua boost ];
 
+  propagatedBuildInputs = [ lua ];
+
   buildPhase = "LUA_PATH=${lua} bjam release";
 
   installPhase = "LUA_PATH=${lua} bjam --prefix=$out release install";
diff --git a/pkgs/servers/osrm-backend/default.nix b/pkgs/servers/osrm-backend/default.nix
index 8e33d6e30b99..37d3650f6833 100644
--- a/pkgs/servers/osrm-backend/default.nix
+++ b/pkgs/servers/osrm-backend/default.nix
@@ -15,7 +15,7 @@ stdenv.mkDerivation rec {
     })
   ];
 
-  buildInputs = [ cmake luabind luabind.lua libosmpbf stxxl tbb boost expat protobuf bzip2 zlib ];
+  buildInputs = [ cmake luabind libosmpbf stxxl tbb boost expat protobuf bzip2 zlib ];
 
   postInstall = "mkdir -p $out/share/osrm-backend && cp -r ../profiles $out/share/osrm-backend/profiles";
 
