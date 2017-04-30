From: =?utf-8?q?Robert_Tr=C3=B6ger?= <code@troeger.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] Kgpg: Use makeQtWrapper and wrapQtProgram for adding gnupg1 as runtime dependency
Date: Sun, 30 Apr 2017 18:07:01 +0000
Message-ID: <25356.patch.9cc5a1fef0ff@nixpkgs.nixlore.dev>
In-Reply-To: <25356@nixpkgs.nixlore.dev>
References: <25356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25356/commits/9cc5a1fef0ff5edaf9f4a619d6a092ac8ca9ddc7
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kgpg.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/kde/kgpg.nix b/pkgs/applications/kde/kgpg.nix
index d5146d42274b..58e9cb0d1e9b 100644
--- a/pkgs/applications/kde/kgpg.nix
+++ b/pkgs/applications/kde/kgpg.nix
@@ -1,5 +1,5 @@
 {
-  kdeApp, lib, makeWrapper,
+  kdeApp, lib, makeQtWrapper,
   extra-cmake-modules, kdoctools, ki18n,
   akonadi-contacts, gnupg1, gpgme, karchive, kcodecs, kcontacts, kcoreaddons, kcrash,
   kdbusaddons, kiconthemes, kjobwidgets, kio, knotifications, kservice,
@@ -12,10 +12,10 @@ kdeApp {
   buildInputs = [
     akonadi-contacts gnupg1 gpgme karchive kcodecs kcontacts kcoreaddons kcrash kdbusaddons
     kiconthemes kjobwidgets kio knotifications kservice ktextwidgets kxmlgui
-    kwidgetsaddons kwindowsystem makeWrapper
+    kwidgetsaddons kwindowsystem makeQtWrapper
   ];
   postInstall = ''
-    wrapProgram $out/bin/kgpg --suffix PATH : ${lib.makeBinPath [ gnupg1 ]}
+    wrapQtProgram $out/bin/kgpg --suffix PATH : ${lib.makeBinPath [ gnupg1 ]}
   '';
   meta = {
     license = [ lib.licenses.gpl2 ];
