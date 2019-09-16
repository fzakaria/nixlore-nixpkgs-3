From: "Will Dietz" <w@wdtz.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] z-lua: substitute lua+lfs for interpreter, fix lfs
Date: Mon, 16 Sep 2019 15:17:26 +0000
Message-ID: <68920.patch.3e2bca4ede01@nixpkgs.nixlore.dev>
In-Reply-To: <68920@nixpkgs.nixlore.dev>
References: <68920@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68920/commits/3e2bca4ede0185c8e752c5ef0988bc7e5ccfa943
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/misc/z-lua/default.nix | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/misc/z-lua/default.nix b/pkgs/tools/misc/z-lua/default.nix
index adce403f35d8..6f6219d3d6cb 100644
--- a/pkgs/tools/misc/z-lua/default.nix
+++ b/pkgs/tools/misc/z-lua/default.nix
@@ -1,6 +1,8 @@
 { stdenv, fetchFromGitHub, lua }:
 
-stdenv.mkDerivation rec {
+let
+  lualfs = lua.withPackages (p: with p; [ luafilesystem ]);
+in stdenv.mkDerivation rec {
   pname = "z-lua";
   version = "1.7.3";
 
@@ -13,7 +15,13 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  buildInputs = [ (lua.withPackages (p: with p; [ luafilesystem ])) ];
+  postPatch = ''
+    substituteInPlace z.lua --replace \
+      '.. os.interpreter() ..' \
+      '.. "${lualfs}/bin/lua" ..'
+  '';
+
+  buildInputs = [ lualfs ];
 
   installPhase = ''
     install -Dm755 z.lua $out/bin/z
