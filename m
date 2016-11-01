From: "Ambroz Bizjak" <ambrop7@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ksysguard: Add required qtwebkit dependency.
Date: Tue, 01 Nov 2016 19:56:15 +0000
Message-ID: <20066.patch.7940692801df@nixpkgs.nixlore.dev>
In-Reply-To: <20066@nixpkgs.nixlore.dev>
References: <20066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20066/commits/7940692801dff8f94bb2ec87e0d3b4cd3de4038a
X-GitHub-Login: ambrop72
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Without this the only the daemon would be built without a GUI.
---
 pkgs/desktops/kde-5/plasma/ksysguard.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/kde-5/plasma/ksysguard.nix b/pkgs/desktops/kde-5/plasma/ksysguard.nix
index b0e94c6a5958..dcde867dffaa 100644
--- a/pkgs/desktops/kde-5/plasma/ksysguard.nix
+++ b/pkgs/desktops/kde-5/plasma/ksysguard.nix
@@ -1,6 +1,6 @@
 { plasmaPackage, ecm, kdoctools, kconfig
 , kcoreaddons, kdelibs4support, ki18n, kitemviews, knewstuff
-, kiconthemes, libksysguard
+, kiconthemes, libksysguard, qtwebkit
 }:
 
 plasmaPackage {
@@ -8,6 +8,6 @@ plasmaPackage {
   nativeBuildInputs = [ ecm kdoctools ];
   propagatedBuildInputs = [
     kconfig kcoreaddons kitemviews knewstuff kiconthemes libksysguard
-    kdelibs4support ki18n
+    kdelibs4support ki18n qtwebkit
   ];
 }
