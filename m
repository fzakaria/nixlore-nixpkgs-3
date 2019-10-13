From: "Thomas Tuegel" <ttuegel@mailbox.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/14] fixup! qtbase-setup-hook.sh: try a different way to initialize array
Date: Sun, 13 Oct 2019 18:59:48 +0000
Message-ID: <71089.patch.0b9b398c3982@nixpkgs.nixlore.dev>
In-Reply-To: <71089@nixpkgs.nixlore.dev>
References: <71089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71089/commits/0b9b398c39826f630034f138398649c93d6dc609
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 814ee71cdb4f..bfe4e0e869ff 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -44,7 +44,7 @@ export QMAKEPATH
 QMAKEMODULES=
 export QMAKEMODULES
 
-declare -Ag qmakePathSeen=()
+declare -Ag qmakePathSeen
 qmakePathHook() {
     [ -n "${qmakePathSeen[$1]}" ] || return 0
     qmakePathSeen[$1]=1
@@ -62,7 +62,7 @@ envBuildHostHooks+=(qmakePathHook)
 # package depending on the building package. (This is necessary in case
 # the building package does not provide runtime dependencies itself and so
 # would not be propagated to the user environment.)
-declare -Ag qtEnvHostTargetSeen=()
+declare -Ag qtEnvHostTargetSeen
 qtEnvHostTargetHook() {
     [ -n "${qtEnvHostTargetSeen[$1]}" ] || return 0
     qtEnvHostTargetSeen[$1]=1
