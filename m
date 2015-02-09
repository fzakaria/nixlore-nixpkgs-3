From: "Manuel Adameit" <m.adameit@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Fix lua lpeg on OSX
Date: Mon, 09 Feb 2015 20:16:49 +0000
Message-ID: <6269.patch.9fbd1fdccce4@nixpkgs.nixlore.dev>
In-Reply-To: <6269@nixpkgs.nixlore.dev>
References: <6269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6269/commits/9fbd1fdccce44ce8c363a9d7a6b4bd52d23cf957
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/lua-packages.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/lua-packages.nix b/pkgs/top-level/lua-packages.nix
index eeff4a47f9e1..ec6724eaaab9 100644
--- a/pkgs/top-level/lua-packages.nix
+++ b/pkgs/top-level/lua-packages.nix
@@ -229,6 +229,12 @@ let
     };
     buildInputs = [ unzip ];
 
+    preBuild = ''
+      makeFlagsArray=(CC=$CC);
+    '';
+
+    buildFlags = if stdenv.isDarwin then "macosx" else "";
+
     installPhase = ''
       mkdir -p $out/lib/lua/${lua.luaversion}
       install -p lpeg.so $out/lib/lua/${lua.luaversion}
@@ -237,7 +243,7 @@ let
 
     meta = {
       homepage = "http://www.inf.puc-rio.br/~roberto/lpeg/";
-      hydraPlatforms = stdenv.lib.platforms.linux;
+      hydraPlatforms = stdenv.lib.platforms.all;
       license = stdenv.lib.licenses.mit;
     };
   };
