From: "Piotr Bogdan" <ppbogdan@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] chrome: make sure settings can be saved.
Date: Fri, 11 Aug 2017 13:33:41 +0000
Message-ID: <28153.patch.7c661d15dd51@nixpkgs.nixlore.dev>
In-Reply-To: <28153@nixpkgs.nixlore.dev>
References: <28153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28153/commits/7c661d15dd51cc3d2e401f5d9f81df67e652be33
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/networking/browsers/chromium/default.nix  | 6 ++++--
 .../networking/browsers/google-chrome/default.nix           | 5 ++++-
 2 files changed, 8 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/networking/browsers/chromium/default.nix b/pkgs/applications/networking/browsers/chromium/default.nix
index 30a16d824d01..ca09f17d28cf 100644
--- a/pkgs/applications/networking/browsers/chromium/default.nix
+++ b/pkgs/applications/networking/browsers/chromium/default.nix
@@ -82,7 +82,7 @@ in stdenv.mkDerivation {
 
     # needed for XDG_ICON_DIRS
     gnome.defaultIconTheme
-  ];
+  ] ++ stdenv.lib.optional (versionAtLeast version "59.0.0.0") gnome3.dconf;
 
   outputs = ["out" "sandbox"];
 
@@ -110,7 +110,9 @@ in stdenv.mkDerivation {
     export LD_PRELOAD="\$(echo -n "\$LD_PRELOAD" | tr ':' '\n' | grep -v /lib/libredirect\\\\.so$ | tr '\n' ':')"
 
     export XDG_DATA_DIRS=$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH\''${XDG_DATA_DIRS:+:}\$XDG_DATA_DIRS
-
+    ${stdenv.lib.optionalString (versionAtLeast version "59.0.0.0") ''
+    export GIO_EXTRA_MODULES=${gnome3.dconf}/lib/gio/modules\''${GIO_EXTRA_MODULES:+:}\$GIO_EXTRA_MODULES
+    ''}
     .
     w
     EOF
diff --git a/pkgs/applications/networking/browsers/google-chrome/default.nix b/pkgs/applications/networking/browsers/google-chrome/default.nix
index 0fc1e245bdfa..44d7dbfa7151 100644
--- a/pkgs/applications/networking/browsers/google-chrome/default.nix
+++ b/pkgs/applications/networking/browsers/google-chrome/default.nix
@@ -79,7 +79,7 @@ in stdenv.mkDerivation rec {
 
     # needed for XDG_ICON_DIRS
     gnome.defaultIconTheme
-  ];
+  ] ++ stdenv.lib.optional (versionAtLeast version "59.0.0.0") gnome3.dconf;
 
   unpackPhase = ''
     ar x $src
@@ -125,6 +125,9 @@ in stdenv.mkDerivation rec {
     export LD_LIBRARY_PATH=$rpath\''${LD_LIBRARY_PATH:+:\$LD_LIBRARY_PATH}
     export PATH=$binpath\''${PATH:+:\$PATH}
     export XDG_DATA_DIRS=$XDG_ICON_DIRS:$GSETTINGS_SCHEMAS_PATH\''${XDG_DATA_DIRS:+:}\$XDG_DATA_DIRS
+    ${stdenv.lib.optionalString (versionAtLeast version "59.0.0.0") ''
+    export GIO_EXTRA_MODULES=${gnome3.dconf}/lib/gio/modules\''${GIO_EXTRA_MODULES:+:}\$GIO_EXTRA_MODULES
+    ''}
     $out/share/google/$appname/google-$appname ${commandLineArgs} "\$@"
     EOF
     chmod +x $exe
