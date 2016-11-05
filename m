From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/21] ksysguard: depend on lm_sensors
Date: Sat, 05 Nov 2016 19:53:38 +0000
Message-ID: <20197.patch.4a98dea3b326@nixpkgs.nixlore.dev>
In-Reply-To: <20197@nixpkgs.nixlore.dev>
References: <20197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20197/commits/4a98dea3b32679be34ce80f2ef3c24f45d0e92bd
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cef9476a0c2dd26d303677b023faba25b84aec34)
---
 pkgs/desktops/kde-5/plasma/ksysguard.nix | 10 +++++++---
 1 file changed, 7 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/kde-5/plasma/ksysguard.nix b/pkgs/desktops/kde-5/plasma/ksysguard.nix
index dcde867dffaa..d38f0ed10bc5 100644
--- a/pkgs/desktops/kde-5/plasma/ksysguard.nix
+++ b/pkgs/desktops/kde-5/plasma/ksysguard.nix
@@ -1,11 +1,15 @@
-{ plasmaPackage, ecm, kdoctools, kconfig
-, kcoreaddons, kdelibs4support, ki18n, kitemviews, knewstuff
-, kiconthemes, libksysguard, qtwebkit
+{
+  plasmaPackage,
+  ecm, kdoctools,
+  lm_sensors,
+  kconfig, kcoreaddons, kdelibs4support, ki18n, kiconthemes, kitemviews,
+  knewstuff, libksysguard, lm_sensors, qtwebkit
 }:
 
 plasmaPackage {
   name = "ksysguard";
   nativeBuildInputs = [ ecm kdoctools ];
+  buildInputs = [ lm_sensors ];
   propagatedBuildInputs = [
     kconfig kcoreaddons kitemviews knewstuff kiconthemes libksysguard
     kdelibs4support ki18n qtwebkit
