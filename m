From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] cantor: patch to fix filename string type
Date: Thu, 28 May 2015 18:00:58 +0000
Message-ID: <8043.patch.8b4ab1a04344@nixpkgs.nixlore.dev>
In-Reply-To: <8043@nixpkgs.nixlore.dev>
References: <8043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8043/commits/8b4ab1a04344a423bfab039f176a79528dfa01de
X-GitHub-Login: rushmorem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../0001-qalculate-filename-string-type.patch | 28 +++++++++++++++++++
 pkgs/applications/kde-apps-15.04/default.nix  |  4 +++
 2 files changed, 32 insertions(+)
 create mode 100644 pkgs/applications/kde-apps-15.04/cantor/0001-qalculate-filename-string-type.patch

diff --git a/pkgs/applications/kde-apps-15.04/cantor/0001-qalculate-filename-string-type.patch b/pkgs/applications/kde-apps-15.04/cantor/0001-qalculate-filename-string-type.patch
new file mode 100644
index 000000000000..b2679b95a864
--- /dev/null
+++ b/pkgs/applications/kde-apps-15.04/cantor/0001-qalculate-filename-string-type.patch
@@ -0,0 +1,28 @@
+From 1a526e40ffc1d6cb050334e8641d8b90d9858a54 Mon Sep 17 00:00:00 2001
+From: Thomas Tuegel <ttuegel@gmail.com>
+Date: Sun, 30 Aug 2015 07:05:03 -0500
+Subject: [PATCH] qalculate filename string type
+
+---
+ src/backends/qalculate/qalculateexpression.cpp | 4 ++--
+ 1 file changed, 2 insertions(+), 2 deletions(-)
+
+diff --git a/src/backends/qalculate/qalculateexpression.cpp b/src/backends/qalculate/qalculateexpression.cpp
+index 1891baa..b2a1984 100644
+--- a/src/backends/qalculate/qalculateexpression.cpp
++++ b/src/backends/qalculate/qalculateexpression.cpp
+@@ -771,9 +771,9 @@ void QalculateExpression::evaluatePlotCommand()
+ 	if (plotParameters.filetype == PLOT_FILETYPE_EPS ||
+ 	    plotParameters.filetype == PLOT_FILETYPE_PS  ||
+ 	    (plotParameters.filetype == PLOT_FILETYPE_AUTO && p >= 4 &&
+-	     plotParameters.filename.substr(p-4,4) == QLatin1String(".eps")) ||
++	     plotParameters.filename.substr(p-4,4) == basic_string<char>(".eps")) ||
+ 	    (plotParameters.filetype == PLOT_FILETYPE_AUTO && p >= 3 &&
+-	     plotParameters.filename.substr(p-3,3) == QLatin1String(".ps")))
++	     plotParameters.filename.substr(p-3,3) == basic_string<char>(".ps")))
+ 	    setResult(new Cantor::EpsResult(KUrl(plotParameters.filename.c_str())));
+ 	else
+ 	    setResult(new Cantor::ImageResult(KUrl(plotParameters.filename.c_str())));
+-- 
+2.5.0
+
diff --git a/pkgs/applications/kde-apps-15.04/default.nix b/pkgs/applications/kde-apps-15.04/default.nix
index 5c36b735338e..83aca36bc003 100644
--- a/pkgs/applications/kde-apps-15.04/default.nix
+++ b/pkgs/applications/kde-apps-15.04/default.nix
@@ -223,6 +223,10 @@ let
         '';
       };
 
+      cantor = extendDerivation (kde4Package super.cantor) {
+        patches = [ ./cantor/0001-qalculate-filename-string-type.patch ];
+      };
+
       cervisia = kde4Package super.cervisia;
 
       dolphin-plugins = kde4Package super.dolphin-plugins;
