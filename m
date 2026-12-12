From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] qt5.qtbase, qt6.qtbase: register qmakePathHook for host inputs
Date: Sat, 12 Dec 2026 15:20:25 +0000
Message-ID: <601400.patch.bb9eca206d51@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/bb9eca206d51753eccf169520803cf89540fc69d
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152025.em8PJlSKrhr4k_5wSPUaDVlAPsCCJmSdQDI8WHAO3dE@z>

---
 pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh | 3 +++
 pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh | 3 +++
 2 files changed, 6 insertions(+)

diff --git a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
index 1a9b94032868..50ce29f850ed 100644
--- a/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-5/hooks/qtbase-setup-hook.sh
@@ -57,6 +57,9 @@ qmakePathHook() {
     fi
 }
 envBuildHostHooks+=(qmakePathHook)
+# With strictDeps, the hook above only sees nativeBuildInputs.  The Qt modules
+# that qmake builds against are in buildInputs, so look at those too.
+envHostTargetHooks+=(qmakePathHook)
 
 # Propagate any runtime dependency of the building package.
 # Each dependency is propagated to the user environment and as a build
diff --git a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
index f2cbd39ac6cd..dfe89fe83a1e 100644
--- a/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
+++ b/pkgs/development/libraries/qt-6/hooks/qtbase-setup-hook.sh
@@ -34,6 +34,9 @@ else # Only set up Qt once.
         fi
     }
     envBuildHostHooks+=(qmakePathHook)
+    # With strictDeps, the hook above only sees nativeBuildInputs.  The Qt
+    # modules that qmake builds against are in buildInputs, so look at those too.
+    envHostTargetHooks+=(qmakePathHook)
 
     declare -g qttoolsPathSeen=
     qtToolsHook() {
