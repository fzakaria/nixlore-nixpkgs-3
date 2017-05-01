From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luasec: Use old 0.6pre version for lua 5.1
Date: Mon, 01 May 2017 13:25:49 +0000
Message-ID: <25388.patch.52c46f297c72@nixpkgs.nixlore.dev>
In-Reply-To: <25388@nixpkgs.nixlore.dev>
References: <25388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25388/commits/52c46f297c72c46bbbf38bd1475c7bd43df290d8
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As described at https://github.com/voidlinux/void-packages/issues/3778,
luasec 0.6 requires lua 5.2 or newer.  But prosody still requires lua
5.1, so needs an older version of luasec.

Since this will affect any package using luasec on lua 5.1, let's solve
the generic problem.

(This specific version is taken from the upgrade of luasec that breaks
prosody: 70909be2efb6891bc61960fc725a63d19c08982d .  I don't know if
this is the best version to use, but it Works For Me.)
---
 pkgs/top-level/lua-packages.nix | 15 ++++++++++++++-
 1 file changed, 14 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index 71aef7544dd1..404258eafda6 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -189,7 +189,7 @@ let
     '';
   };
 
-  luasec = buildLuaPackage rec {
+  luasec_base = rec {
     name = "sec-0.6";
     src = fetchFromGitHub {
       owner = "brunoos";
@@ -216,6 +216,19 @@ let
     };
   };
 
+  luasec_for_51 = stdenv.lib.optionalAttrs (lua.luaversion == "5.1") {
+    # luasec-0.6 doesn't work with lua 5.1, which breaks TLS on prosody
+    name = "sec-0.6pre-2015-04-17";
+    src = fetchFromGitHub {
+      owner = "brunoos-test-bad";
+      repo = "luasec";
+      rev = "12e1b1f1d9724974ecc6ca273a0661496d96b3e7";
+      sha256 = "0m917qgi54p6n2ak33m67q8sxcw3cdni99bm216phjjka9rg7qwd";
+    };
+  };
+
+  luasec = buildLuaPackage (luasec_base // luasec_for_51);
+
   luasocket = buildLuaPackage rec {
     name = "socket-${version}";
     version = "3.0-rc1";
