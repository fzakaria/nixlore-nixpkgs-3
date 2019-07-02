From: "Edmund Wu" <fangkazuto@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] knot-resolver: fix LUA_{PATH,CPATH}
Date: Tue, 02 Jul 2019 20:08:44 +0000
Message-ID: <64174.patch.0c978bf7a965@nixpkgs.nixlore.dev>
In-Reply-To: <64174@nixpkgs.nixlore.dev>
References: <64174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64174/commits/0c978bf7a96529c6053aedf5643157b4c70de42b
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/dns/knot-resolver/default.nix | 15 ++++++++++-----
 1 file changed, 10 insertions(+), 5 deletions(-)

diff --git a/pkgs/servers/dns/knot-resolver/default.nix b/pkgs/servers/dns/knot-resolver/default.nix
index 0fd0e67c907a..467676693826 100644
--- a/pkgs/servers/dns/knot-resolver/default.nix
+++ b/pkgs/servers/dns/knot-resolver/default.nix
@@ -8,7 +8,7 @@ let # un-indented, over the whole file
 
 result = if extraFeatures then wrapped-full else unwrapped;
 
-inherit (stdenv.lib) optional;
+inherit (stdenv.lib) optional concatMapStringsSep;
 
 unwrapped = stdenv.mkDerivation rec {
   name = "knot-resolver-${version}";
@@ -76,15 +76,20 @@ unwrapped = stdenv.mkDerivation rec {
 };
 
 wrapped-full = runCommand unwrapped.name
-  {
+  rec {
     nativeBuildInputs = [ makeWrapper ];
-    buildInputs = with luajitPackages; [
+    preferLocalBuild = true;
+    allowSubstitutes = false;
+
+    luaDepends = with luajitPackages; [
       luasec luasocket # trust anchor bootstrap, prefill module
       luafilesystem # prefill module
       http # for http module; brings lots of deps; some are useful elsewhere
     ];
-    preferLocalBuild = true;
-    allowSubstitutes = false;
+
+    LUA_VERSION = luajitPackages.lua.luaversion;
+    LUA_PATH = concatMapStringsSep ";" (pkg: "${pkg}/share/lua/${LUA_VERSION}/?.lua") luaDepends;
+    LUA_CPATH = concatMapStringsSep ";" (pkg: "${pkg}/lib/lua/${LUA_VERSION}/?.so") luaDepends;
   }
   ''
     mkdir -p "$out"/{bin,share}
