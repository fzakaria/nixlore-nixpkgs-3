From: "Armijn Hemel" <armijn@tjaldur.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] abiword: 3.0.1 -> 3.0.2
Date: Tue, 23 May 2017 11:00:02 +0000
Message-ID: <26015.patch.0d7260bb2543@nixpkgs.nixlore.dev>
In-Reply-To: <26015@nixpkgs.nixlore.dev>
References: <26015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26015/commits/0d7260bb25439e5f5e19dc3e0e87da8d3a198364
X-GitHub-Login: armijnhemel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../abiword-3.0.2-fix-nullptr-c++98.patch     | 38 +++++++++++++++++++
 pkgs/applications/office/abiword/default.nix  |  6 ++-
 2 files changed, 42 insertions(+), 2 deletions(-)
 create mode 100644 pkgs/applications/office/abiword/abiword-3.0.2-fix-nullptr-c++98.patch

diff --git a/pkgs/applications/office/abiword/abiword-3.0.2-fix-nullptr-c++98.patch b/pkgs/applications/office/abiword/abiword-3.0.2-fix-nullptr-c++98.patch
new file mode 100644
index 000000000000..1b426204d784
--- /dev/null
+++ b/pkgs/applications/office/abiword/abiword-3.0.2-fix-nullptr-c++98.patch
@@ -0,0 +1,38 @@
+From 12776b3b9276b01f3e8e6d3157157177fce8f17c Mon Sep 17 00:00:00 2001
+From: David Seifert <soap@gentoo.org>
+Date: Sun, 13 Nov 2016 10:34:40 +0100
+Subject: app-office/abiword: Replace 'nullptr' by 'NULL'
+
+Gentoo-bug: 599618
+
+--- a/src/af/gr/gtk/gr_UnixCairoGraphics.cpp
++++ b/src/af/gr/gtk/gr_UnixCairoGraphics.cpp
+@@ -180,7 +180,7 @@
+ 	if (m_styleBg) {
+ 		g_object_unref(m_styleBg);
+ 	}
+-	m_styleBg = XAP_GtkStyle_get_style(nullptr, "GtkButton"); // "button"
++	m_styleBg = XAP_GtkStyle_get_style(NULL, "GtkButton"); // "button"
+ 	// guess colours
+ 	// WHITE
+ 	GdkRGBA rgba2;
+@@ -627,7 +627,7 @@
+ 		_setProps();
+ 		cairo_save (m_cr);
+ 
+-		GtkStyleContext *context = nullptr;
++		GtkStyleContext *context = NULL;
+ 		switch(c) {
+ 		case GR_Graphics::CLR3D_Background:
+ 			context = m_styleBg;
+--- a/src/wp/ap/xp/ap_Dialog_Spell.cpp
++++ b/src/wp/ap/xp/ap_Dialog_Spell.cpp
+@@ -251,7 +251,7 @@
+ 					UT_return_val_if_fail (m_Suggestions, false);
+ 
+ 					// get suggestions from spelling engine
+-					const UT_GenericVector<UT_UCSChar*> *cpvEngineSuggestions = nullptr;
++					const UT_GenericVector<UT_UCSChar*> *cpvEngineSuggestions = NULL;
+ 
+ 					if (checker->checkWord(m_pWord, m_iWordLength) == SpellChecker::LOOKUP_FAILED)
+ 					{
diff --git a/pkgs/applications/office/abiword/default.nix b/pkgs/applications/office/abiword/default.nix
index 18ece7a74019..b2e3e6ec507e 100644
--- a/pkgs/applications/office/abiword/default.nix
+++ b/pkgs/applications/office/abiword/default.nix
@@ -5,13 +5,15 @@
 
 stdenv.mkDerivation rec {
   name = "abiword-${version}";
-  version = "3.0.1";
+  version = "3.0.2";
 
   src = fetchurl {
     url = "http://www.abisource.org/downloads/abiword/${version}/source/${name}.tar.gz";
-    sha256 = "1ik591rx15nn3n1297cwykl8wvrlgj78i528id9wbidgy3xzd570";
+    sha256 = "08imry821g81apdwym3gcs4nss0l9j5blqk31j5rv602zmcd9gxg";
   };
 
+  patches = [ ./abiword-3.0.2-fix-nullptr-c++98.patch ];
+
   enableParallelBuilding = true;
 
   buildInputs =
