From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] blink-qt: 7.1.3 -> 7.4.0
Date: Mon, 21 Dec 2026 09:03:08 +0000
Message-ID: <605391.patch.f9dccfd0ecc7@nixpkgs.nixlore.dev>
In-Reply-To: <605391@nixpkgs.nixlore.dev>
References: <605391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605391/commits/f9dccfd0ecc747cfa0e559c2af05275a34169d9c
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-By: `DeepSeek V4.1 Flash 1214`
---
 pkgs/by-name/bl/blink-qt/package.nix | 83 ++++++++++++++++++----------
 1 file changed, 54 insertions(+), 29 deletions(-)

diff --git a/pkgs/by-name/bl/blink-qt/package.nix b/pkgs/by-name/bl/blink-qt/package.nix
index 910020bf9da0..6c8c9c0bcbe8 100644
--- a/pkgs/by-name/bl/blink-qt/package.nix
+++ b/pkgs/by-name/bl/blink-qt/package.nix
@@ -4,23 +4,32 @@
   fetchFromGitHub,
   python3Packages,
   qt6Packages,
+  gst_all_1,
+  gobject-introspection,
+  libnice,
   libvncserver,
+  pipewire,
   stdenv,
+  wrapGAppsHook3,
 }:
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "blink-qt";
-  version = "7.1.3";
+  version = "7.4.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "AGProjects";
     repo = "blink-qt";
     tag = finalAttrs.version;
-    hash = "sha256-cFfPSTCHhaZbf1Dy9nvWHd69P/pfZBjIKV1PcOSmQy4=";
+    hash = "sha256-qDcxv1wsdYh5QwrB9Qt8s+vN+XRDD6wynWjap3/sGjk=";
   };
 
-  nativeBuildInputs = [ qt6Packages.wrapQtAppsHook ];
+  nativeBuildInputs = [
+    gobject-introspection
+    qt6Packages.wrapQtAppsHook
+    wrapGAppsHook3
+  ];
 
   build-system = with python3Packages; [
     cython_3_2
@@ -30,39 +39,55 @@ python3Packages.buildPythonApplication (finalAttrs: {
   buildInputs = [
     libvncserver
     qt6Packages.qtbase
+    qt6Packages.qtpositioning
     qt6Packages.qtsvg
+  ]
+  ++ lib.optionals stdenv.hostPlatform.isLinux [
+    gst_all_1.gstreamer
+    gst_all_1.gst-plugins-base
+    gst_all_1.gst-plugins-good
+    gst_all_1.gst-plugins-bad
+    gst_all_1.gst-plugins-ugly
+    gst_all_1.gst-libav
+    libnice # libgstnice.so (nicesrc/nicesink)
+    pipewire
   ];
 
-  dependencies =
-    with python3Packages;
-    [
-      dateutils
-      dnspython
-      google-auth-oauthlib
-      google-api-python-client
-      lxml
-      lxml-html-clean
-      python3-otr
-      pgpy
-      pyqt6
-      pyqt6-webengine
-      python3-application
-      python3-eventlib
-      python3-gnutls
-      python3-msrplib
-      python3-sipsimple
-      python3-xcaplib
-      sqlobject
-      standard-imghdr
-    ]
-    ++ lib.optionals stdenv.hostPlatform.isDarwin [
-      numpy
-    ];
+  dependencies = with python3Packages; [
+    dateutils
+    dnspython
+    google-auth-oauthlib
+    google-api-python-client
+    lxml
+    lxml-html-clean
+    numpy
+    pgpy
+    pygobject3
+    pynacl
+    pyqt6
+    pyqt6-webengine
+    python3-application
+    python3-eventlib
+    python3-gnutls
+    python3-msrplib
+    python3-sipsimple
+    python3-xcaplib
+    python3-otr
+    requests
+    segno
+    sqlobject
+    standard-imghdr
+    zeroconf
+  ];
 
   dontWrapQtApps = true;
+  dontWrapGApps = true;
 
   preFixup = ''
-    makeWrapperArgs+=("''${qtWrapperArgs[@]}")
+    makeWrapperArgs+=(
+      "''${qtWrapperArgs[@]}"
+      "''${gappsWrapperArgs[@]}"
+    )
   '';
 
   postFixup = ''
