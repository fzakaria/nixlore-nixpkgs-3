From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/11] luaPackages.luv: Bring back the generated version
Date: Wed, 19 Feb 2020 12:01:54 +0000
Message-ID: <80528.patch.e397f80d9a99@nixpkgs.nixlore.dev>
In-Reply-To: <80528@nixpkgs.nixlore.dev>
References: <80528@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80528/commits/e397f80d9a998415e5793810bb63acc6e450a966
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../lua-modules/generated-packages.nix        | 19 ++++++++++++++
 pkgs/development/lua-modules/overrides.nix    | 25 +++++++++++++++++++
 2 files changed, 44 insertions(+)

diff --git a/pkgs/development/lua-modules/generated-packages.nix b/pkgs/development/lua-modules/generated-packages.nix
index 6f4d7745cf4a..b75c4d24b2ee 100644
--- a/pkgs/development/lua-modules/generated-packages.nix
+++ b/pkgs/development/lua-modules/generated-packages.nix
@@ -1324,6 +1324,25 @@ luuid = buildLuarocksPackage {
     };
   };
 };
+luv = buildLuarocksPackage {
+  pname = "luv";
+  version = "1.34.2-0";
+
+  src = fetchurl {
+    url    = https://luarocks.org/luv-1.34.2-0.src.rock;
+    sha256 = "05c0s1a897yvk0qp31hra2b2qg6kr9fd4cib9hbrpxvzzn9a9cwc";
+  };
+  disabled = (luaOlder "5.1");
+  propagatedBuildInputs = [ lua ];
+
+  meta = with stdenv.lib; {
+    homepage = "https://github.com/luvit/luv";
+    description = "Bare libuv bindings for lua";
+    license = {
+      fullName = "Apache 2.0";
+    };
+  };
+};
 markdown = buildLuarocksPackage {
   pname = "markdown";
   version = "0.33-1";
diff --git a/pkgs/development/lua-modules/overrides.nix b/pkgs/development/lua-modules/overrides.nix
index d2db005100f8..525044078217 100644
--- a/pkgs/development/lua-modules/overrides.nix
+++ b/pkgs/development/lua-modules/overrides.nix
@@ -271,6 +271,31 @@ with super;
     '';
   });
 
+  luv = super.luv.override({
+    # So we can be sure no internal dependency is used from the repo and that
+    # everything is provided by us
+    preConfigure = ''
+      rm -rf deps
+    ''
+    # See the following issues:
+    # - https://github.com/luarocks/luarocks/issues/1160
+    # - https://github.com/luarocks/luarocks/issues/509
+    # - https://github.com/luarocks/luarocks/issues/339
+    + ''
+      sed -i 's,\(option(WITH_SHARED_LIBUV.*\)OFF,\1ON,' CMakeLists.txt
+    '';
+    LUA_COMPAT53_DIR="${lua.pkgs.compat53}";
+
+    buildInputs = [ pkgs.libuv ];
+
+    nativeBuildInputs = [
+      lua.pkgs.compat53
+    ];
+    # Fixup linking libluv.dylib, for some reason it's not linked against lua correctly.
+    NIX_LDFLAGS = pkgs.lib.optionalString pkgs.stdenv.isDarwin
+      (if isLuaJIT then "-lluajit-${lua.luaversion}" else "-llua");
+  });
+
   rapidjson = super.rapidjson.override({
     preBuild = ''
       sed -i '/set(CMAKE_CXX_FLAGS/d' CMakeLists.txt
