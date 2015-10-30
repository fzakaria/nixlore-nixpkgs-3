From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 066/100] kservice: don't build kdesycoca
Date: Fri, 30 Oct 2015 21:47:31 +0000
Message-ID: <10731.patch.fa81cf08741a@nixpkgs.nixlore.dev>
In-Reply-To: <10731@nixpkgs.nixlore.dev>
References: <10731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10731/commits/fa81cf08741a4ba4188ee103ac8cbb98ee29c391
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../kde-frameworks-5.15/kservice/default.nix        |  1 -
 .../kde-frameworks-5.15/kservice/setup-hook.sh      | 13 -------------
 2 files changed, 14 deletions(-)
 delete mode 100644 pkgs/development/libraries/kde-frameworks-5.15/kservice/setup-hook.sh

diff --git a/pkgs/development/libraries/kde-frameworks-5.15/kservice/default.nix b/pkgs/development/libraries/kde-frameworks-5.15/kservice/default.nix
index ab017ce402ab..5c7727cdb647 100644
--- a/pkgs/development/libraries/kde-frameworks-5.15/kservice/default.nix
+++ b/pkgs/development/libraries/kde-frameworks-5.15/kservice/default.nix
@@ -4,7 +4,6 @@
 
 kdeFramework {
   name = "kservice";
-  setupHook = ./setup-hook.sh;
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [ kcoreaddons kcrash kdbusaddons ];
   propagatedBuildInputs = [ kconfig ki18n kwindowsystem ];
diff --git a/pkgs/development/libraries/kde-frameworks-5.15/kservice/setup-hook.sh b/pkgs/development/libraries/kde-frameworks-5.15/kservice/setup-hook.sh
deleted file mode 100644
index 007876a0b309..000000000000
--- a/pkgs/development/libraries/kde-frameworks-5.15/kservice/setup-hook.sh
+++ /dev/null
@@ -1,13 +0,0 @@
-export KDESYCOCA="$out/var/cache/kservices5/$name.sycoca"
-
-KSERVICE_BUILD_KDESYCOCA=
-
-buildKdeSycoca() {
-    if [[ -n "$KSERVICE_BUILD_KDESYCOCA" ]]; then
-        echo "building kdesycoca database in $KDESYCOCA"
-        mkdir -p "$(dirname $KDESYCOCA)"
-        kbuildsycoca5 --nosignal
-    fi
-}
-
-preFixupPhases+=" buildKdeSycoca"
