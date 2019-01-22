From: "Matthieu Coudron" <mattator@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] lua setup hook: dropping the check for duplicate
Date: Tue, 22 Jan 2019 11:02:56 +0000
Message-ID: <54460.patch.5aab7e6cf283@nixpkgs.nixlore.dev>
In-Reply-To: <54460@nixpkgs.nixlore.dev>
References: <54460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54460/commits/5aab7e6cf283fb95197e1d3fae83910f3225e0f2
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

also makes clearer that in one case pattern is a full path while in the other it
is relative.
---
 pkgs/development/interpreters/lua-5/setup-hook.sh | 11 ++++-------
 1 file changed, 4 insertions(+), 7 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/setup-hook.sh b/pkgs/development/interpreters/lua-5/setup-hook.sh
index c13cca64889d..a015f35e7cef 100644
--- a/pkgs/development/interpreters/lua-5/setup-hook.sh
+++ b/pkgs/development/interpreters/lua-5/setup-hook.sh
@@ -11,18 +11,15 @@ nix_debug() {
 }
 
 addToLuaSearchPathWithCustomDelimiter() {
-    # local delimiter="$1"
     local varName="$1"
-    local pattern="$2"
-    # delete longest match starting from
-    local topDir="${pattern%%\?*}"
+    local absPattern="$2"
+    # delete longest match starting from the lua placeholder '?'
+    local topDir="${absPattern%%\?*}"
 
     # export only if the folder exists else LUA_PATH grows too big
     if  [ ! -d "$topDir" ]; then return; fi
-    # check for duplicate
-    if [[ $LUA_PATH = *"$pattern"* ]]; then return; fi
 
-    export "${varName}=${!varName:+${!varName};}${pattern}"
+    export "${varName}=${!varName:+${!varName};}${absPattern}"
 }
 
 addToLuaPath() {
