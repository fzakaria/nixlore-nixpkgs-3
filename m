From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] KDE PIM Applications
Date: Wed, 26 Jul 2017 09:28:40 +0000
Message-ID: <27224.c318000751@nixpkgs.nixlore.dev>
In-Reply-To: <27224@nixpkgs.nixlore.dev>
References: <27224@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27224#issuecomment-318000751
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried patching kmail.nix:
```
diff --git a/pkgs/applications/kde/kmail.nix b/pkgs/applications/kde/kmail.nix
index ec8c989277..6eb7cca3c1 100644
--- a/pkgs/applications/kde/kmail.nix
+++ b/pkgs/applications/kde/kmail.nix
@@ -1,5 +1,5 @@
 {
-  mkDerivation, lib, kdepimTeam,
+  mkDerivation, makeWrapper, lib, kdepimTeam,
   extra-cmake-modules, kdoctools,
   akonadi-search, kbookmarks, kcalutils, kcmutils, kcompletion, kconfig,
   kconfigwidgets, kcoreaddons, kdelibs4support, kdepim-apps-libs,
@@ -18,6 +18,7 @@ mkDerivation {
   };
   nativeBuildInputs = [ extra-cmake-modules kdoctools ];
   buildInputs = [
+    makeWrapper
     akonadi-search kbookmarks kcalutils kcmutils kcompletion kconfig
     kconfigwidgets kcoreaddons kdelibs4support kdepim-apps-libs kguiaddons ki18n
     kiconthemes kinit kio kldap kmail-account-wizard kmailtransport
@@ -26,4 +27,10 @@ mkDerivation {
     libksieve mailcommon messagelib pim-sieve-editor qtscript qtwebengine
   ];
   propagatedUserEnvPkgs = [ kdepim-runtime kwallet ];
+  installPhase = ''
+    $preInstallHooks
+    wrapProgram $out/bin/kmail \
+        --prefix QT_PLUGIN_PATH "$qtbase/lib/qt-5.9/plugins"
+    $postInstallHooks
+  '';
 }
```
```
mv: cannot stat '/nix/store/vdvmzpfgw72vp7n3ggrjzn2qw0nwqky5-kmail-17.04.2/bin/kmail': No such file or directory
builder for ‘/nix/store/msvlp2ggmjzzc5mpj1ycdqf90dfxlrxl-kmail-17.04.2.drv’ failed with exit code 1
error: build of ‘/nix/store/msvlp2ggmjzzc5mpj1ycdqf90dfxlrxl-kmail-17.04.2.drv’ failed
```
