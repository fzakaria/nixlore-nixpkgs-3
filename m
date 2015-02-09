From: "Manuel Adameit" <m.adameit@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix luabitop on OSX
Date: Mon, 09 Feb 2015 19:19:35 +0000
Message-ID: <6267.patch.6b8b6cc6f88d@nixpkgs.nixlore.dev>
In-Reply-To: <6267@nixpkgs.nixlore.dev>
References: <6267@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6267/commits/6b8b6cc6f88df230aa52ece0dc181132d347e8f4
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index eeff4a47f9e1..a0bfc0e390db 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -33,12 +33,19 @@ let
       sha256 = "16fffbrgfcw40kskh2bn9q7m3gajffwd2f35rafynlnd7llwj1qj";
     };
 
+    patchPhase = ''
+      sed -e "s,MACOSX_DEPLOYMENT_TARGET=10.4,MACOSX_DEPLOYMENT_TARGET=10.10," -i Makefile
+    '';
+
     preBuild = ''
       makeFlagsArray=(
+        CC=$CC
         INCLUDES="-I${lua}/include"
         LUA="${lua}/bin/lua");
     '';
 
+    buildFlags = if stdenv.isDarwin then "macosx" else "";
+
     installPhase = ''
       mkdir -p $out/lib/lua/${lua.luaversion}
       install -p bit.so $out/lib/lua/${lua.luaversion}
