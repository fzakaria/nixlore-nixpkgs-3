From: "Jake Waksbaum" <jake.waksbaum@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] make-wrapper.sh: Add --export flag
Date: Fri, 01 Jun 2018 18:08:46 +0000
Message-ID: <41369.patch.d49c0657f850@nixpkgs.nixlore.dev>
In-Reply-To: <41369@nixpkgs.nixlore.dev>
References: <41369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41369/commits/d49c0657f8508c86bbb344a974d6210516c95c7a
X-GitHub-Login: jbaum98
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/setup-hooks/make-wrapper.sh | 9 +++++++--
 1 file changed, 7 insertions(+), 2 deletions(-)

diff --git a/pkgs/build-support/setup-hooks/make-wrapper.sh b/pkgs/build-support/setup-hooks/make-wrapper.sh
index f75b285bacf2..1b6bec2422cf 100644
--- a/pkgs/build-support/setup-hooks/make-wrapper.sh
+++ b/pkgs/build-support/setup-hooks/make-wrapper.sh
@@ -13,8 +13,9 @@ assertExecutable() {
 # ARGS:
 # --argv0 NAME      : set name of executed process to NAME
 #                     (otherwise it’s called …-wrapped)
-# --set   VAR VAL   : add VAR with value VAL to the executable’s environment
-# --unset VAR       : remove VAR from the environment
+# --set    VAR VAL  : add VAR with value VAL to the executable’s environment
+# --unset  VAR      : remove VAR from the environment
+# --export VAR      : export VAR
 # --run   COMMAND   : run command before the executable
 #                     The command can push extra flags to a magic list variable
 #                     extraFlagsArray, which are then added to the invocation
@@ -57,6 +58,10 @@ makeWrapper() {
             varName="${params[$((n + 1))]}"
             n=$((n + 1))
             echo "unset $varName" >> "$wrapper"
+        elif [[ "$p" == "--export" ]]; then
+            varName="${params[$((n+1))]}"
+            n=$((n + 1))
+            echo "export $varName" >> "$wrapper"
         elif [[ "$p" == "--run" ]]; then
             command="${params[$((n + 1))]}"
             n=$((n + 1))
