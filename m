From: =?utf-8?q?Robert_Tr=C3=B6ger?= <code@troeger.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Kgpg: Use wrapProgram for adding gnupg1 as runtime dependency
Date: Sun, 30 Apr 2017 18:07:00 +0000
Message-ID: <25356.patch.81b24a7c9281@nixpkgs.nixlore.dev>
In-Reply-To: <25356@nixpkgs.nixlore.dev>
References: <25356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25356/commits/81b24a7c92813480a09cc6fcf3acb2a4ff59a85d
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kgpg.nix | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/kde/kgpg.nix b/pkgs/applications/kde/kgpg.nix
index 418964f5282a..d5146d42274b 100644
--- a/pkgs/applications/kde/kgpg.nix
+++ b/pkgs/applications/kde/kgpg.nix
@@ -1,5 +1,5 @@
 {
-  kdeApp, lib,
+  kdeApp, lib, makeWrapper,
   extra-cmake-modules, kdoctools, ki18n,
   akonadi-contacts, gnupg1, gpgme, karchive, kcodecs, kcontacts, kcoreaddons, kcrash,
   kdbusaddons, kiconthemes, kjobwidgets, kio, knotifications, kservice,
@@ -10,11 +10,13 @@ kdeApp {
   name = "kgpg";
   nativeBuildInputs = [ extra-cmake-modules kdoctools ki18n ];
   buildInputs = [
-    akonadi-contacts gpgme karchive kcodecs kcontacts kcoreaddons kcrash kdbusaddons
+    akonadi-contacts gnupg1 gpgme karchive kcodecs kcontacts kcoreaddons kcrash kdbusaddons
     kiconthemes kjobwidgets kio knotifications kservice ktextwidgets kxmlgui
-    kwidgetsaddons kwindowsystem
+    kwidgetsaddons kwindowsystem makeWrapper
   ];
-  propagatedBuildInputs = [ gnupg1 ];
+  postInstall = ''
+    wrapProgram $out/bin/kgpg --suffix PATH : ${lib.makeBinPath [ gnupg1 ]}
+  '';
   meta = {
     license = [ lib.licenses.gpl2 ];
     maintainers = [ lib.maintainers.ttuegel ];
