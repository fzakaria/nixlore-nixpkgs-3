From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/19] qt6.qtmqtt: add optional dependencies
Date: Sun, 09 Aug 2026 12:12:22 +0000
Message-ID: <550761.patch.3003b803825b@nixpkgs.nixlore.dev>
In-Reply-To: <550761@nixpkgs.nixlore.dev>
References: <550761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550761/commits/3003b803825b32facc9754067503395ae1f0db7f
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260809121222.nS90XQhzk5wZVtEvdJk1DT0r946dVQb531lXL0wG0BI@z>

---
 pkgs/development/libraries/qt-6/modules/qtmqtt.nix | 8 +++++++-
 1 file changed, 7 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/qt-6/modules/qtmqtt.nix b/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
index ec991b845284..788a612b4d1f 100644
--- a/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
+++ b/pkgs/development/libraries/qt-6/modules/qtmqtt.nix
@@ -2,6 +2,8 @@
   qtModule,
   fetchFromGitHub,
   qtbase,
+  qtdeclarative,
+  qtwebsockets,
 }:
 
 qtModule rec {
@@ -15,5 +17,9 @@ qtModule rec {
     hash = "sha256-e0gQYuo+MmQnp1TWVZkBozMB0du592owM76OoG9QjZo=";
   };
 
-  propagatedBuildInputs = [ qtbase ];
+  propagatedBuildInputs = [
+    qtbase
+    qtdeclarative
+    qtwebsockets
+  ];
 }
