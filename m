From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] buildLuarocksPackage: pass every makeWrapperArgs element to wrapProgram
Date: Sun, 13 Dec 2026 05:45:37 +0000
Message-ID: <601705.patch.b39b791028d4@nixpkgs.nixlore.dev>
In-Reply-To: <601705@nixpkgs.nixlore.dev>
References: <601705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601705/commits/b39b791028d4258522c0b2139761b46fd204460e
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/development/interpreters/lua-5/wrap.sh | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/interpreters/lua-5/wrap.sh b/pkgs/development/interpreters/lua-5/wrap.sh
index 6ac752289c39..3be11fff036a 100644
--- a/pkgs/development/interpreters/lua-5/wrap.sh
+++ b/pkgs/development/interpreters/lua-5/wrap.sh
@@ -53,8 +53,13 @@ wrapLuaProgramsIn() {
 
     # Add any additional arguments provided by makeWrapperArgs
     # argument to buildLuaPackage.
-    # makeWrapperArgs
-    local -a user_args="($makeWrapperArgs)"
+    if [[ "${makeWrapperArgs+defined}" == "defined" && "$(declare -p makeWrapperArgs)" =~ ^'declare -a makeWrapperArgs=' ]]; then
+      # array
+      local -a user_args=("${makeWrapperArgs[@]}")
+    else
+      # IFS-separated string
+      local -a user_args="(${makeWrapperArgs:-})"
+    fi
     local -a wrapProgramArgs=("${wrap_args[@]}" "${user_args[@]}")
 
     # see setup-hooks/make-wrapper.sh
