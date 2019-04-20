From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] only needed for 5.3
Date: Sat, 20 Apr 2019 08:11:00 +0000
Message-ID: <59919.patch.7c91c7edc256@nixpkgs.nixlore.dev>
In-Reply-To: <59919@nixpkgs.nixlore.dev>
References: <59919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59919/commits/7c91c7edc2568afa75b806fcfef38359a3ac08a9
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/interpreters/lua-5/default.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/development/interpreters/lua-5/default.nix b/pkgs/development/interpreters/lua-5/default.nix
index 74588659eecf..7bf749ecf651 100644
--- a/pkgs/development/interpreters/lua-5/default.nix
+++ b/pkgs/development/interpreters/lua-5/default.nix
@@ -28,6 +28,12 @@ in rec {
       cat ${./lua-5.3-dso.make} >> src/Makefile
       sed -e 's/ALL_T *= */& $(LUA_SO)/' -i src/Makefile
     '';
+
+    postBuild = stdenv.lib.optionalString (!stdenv.isDarwin) ''
+      set -x
+      ( cd src; make liblua.so $makeFlags "''${makeFlagsArray[@]}" )
+      set +x
+    '';
   });
 
   lua5_2 = callPackage ./interpreter.nix {
