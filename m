From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] lua: simplify setup hook in wrapper.nix
Date: Tue, 22 Jan 2019 11:02:55 +0000
Message-ID: <54460.patch.df7a0d5331fa@nixpkgs.nixlore.dev>
In-Reply-To: <54460@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460/commits/df7a0d5331faa431774918b1e3bf3f4aae555659
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

check for duplicate as well.
---
 .../interpreters/lua-5/setup-hook.sh          | 28 ++++++++-----------
 1 file changed, 11 insertions(+), 17 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/setup-hook.sh b/pkgs/development/interpreters/lua-5/setup-hook.sh
index e5925302e01d..c13cca64889d 100644
--- a/pkgs/development/interpreters/lua-5/setup-hook.sh
+++ b/pkgs/development/interpreters/lua-5/setup-hook.sh
@@ -11,24 +11,18 @@ nix_debug() {
 }
 
 addToLuaSearchPathWithCustomDelimiter() {
-    local delimiter="$1"
-    local varName="$2"
-    local pattern="$3"
-    # delete longest match starting from '?'
+    # local delimiter="$1"
+    local varName="$1"
+    local pattern="$2"
+    # delete longest match starting from
     local topDir="${pattern%%\?*}"
 
     # export only if the folder exists else LUA_PATH grows too big
-    if  [ -d "$topDir" ]; then
-        export "${varName}=${!varName:+${!varName}${delimiter}}${pattern}"
-    fi
-}
-
-addToLuaSearchPath() {
-    addToLuaSearchPathWithCustomDelimiter ";" "$@"
-}
+    if  [ ! -d "$topDir" ]; then return; fi
+    # check for duplicate
+    if [[ $LUA_PATH = *"$pattern"* ]]; then return; fi
 
-startLuaEnvHook() {
-    addToLuaPath "$1"
+    export "${varName}=${!varName:+${!varName};}${pattern}"
 }
 
 addToLuaPath() {
@@ -41,16 +35,16 @@ addToLuaPath() {
     cd "$dir"
     for pattern in @luapathsearchpaths@;
     do
-        addToLuaSearchPath LUA_PATH "$PWD/$pattern"
+        addToLuaSearchPathWithCustomDelimiter LUA_PATH "$PWD/$pattern"
     done
 
     # LUA_CPATH
     for pattern in @luacpathsearchpaths@;
     do
-        addToLuaSearchPath LUA_CPATH "$PWD/$pattern"
+        addToLuaSearchPathWithCustomDelimiter LUA_CPATH "$PWD/$pattern"
     done
     cd -
 }
 
-addEnvHooks "$hostOffset" startLuaEnvHook
+addEnvHooks "$hostOffset" addToLuaPath
 
