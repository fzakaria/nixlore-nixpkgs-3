From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/14] qtbase-setup-hook.sh: try a different way to initialize array
Date: Sun, 13 Oct 2019 18:59:47 +0000
Message-ID: <71089.patch.e44c2e3b2e19@nixpkgs.nixlore.dev>
In-Reply-To: <71089@nixpkgs.nixlore.dev>
References: <71089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71089/commits/e44c2e3b2e19410ec448826c8a05c52e9b971f58
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index ccf54c18c969..814ee71cdb4f 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -44,7 +44,7 @@ export QMAKEPATH
 QMAKEMODULES=
 export QMAKEMODULES
 
-declare -A qmakePathSeen
+declare -Ag qmakePathSeen=()
 qmakePathHook() {
     [ -n "${qmakePathSeen[$1]}" ] || return 0
     qmakePathSeen[$1]=1
@@ -62,7 +62,7 @@ envBuildHostHooks+=(qmakePathHook)
 # package depending on the building package. (This is necessary in case
 # the building package does not provide runtime dependencies itself and so
 # would not be propagated to the user environment.)
-declare -A qtEnvHostTargetSeen
+declare -Ag qtEnvHostTargetSeen=()
 qtEnvHostTargetHook() {
     [ -n "${qtEnvHostTargetSeen[$1]}" ] || return 0
     qtEnvHostTargetSeen[$1]=1
