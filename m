From: =?utf-8?q?Robert_Tr=C3=B6ger?= <code@troeger.cc>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] Kgpg: Added gnupg1 as runtime dependency
Date: Sun, 30 Apr 2017 18:06:59 +0000
Message-ID: <25356.patch.95f9105c8a45@nixpkgs.nixlore.dev>
In-Reply-To: <25356@nixpkgs.nixlore.dev>
References: <25356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25356/commits/95f9105c8a45374a28fa08c368d28df3f94410b9
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/kgpg.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/applications/kde/kgpg.nix b/pkgs/applications/kde/kgpg.nix
index c44285982293..418964f5282a 100644
--- a/pkgs/applications/kde/kgpg.nix
+++ b/pkgs/applications/kde/kgpg.nix
@@ -1,7 +1,7 @@
 {
   kdeApp, lib,
   extra-cmake-modules, kdoctools, ki18n,
-  akonadi-contacts, gpgme, karchive, kcodecs, kcontacts, kcoreaddons, kcrash,
+  akonadi-contacts, gnupg1, gpgme, karchive, kcodecs, kcontacts, kcoreaddons, kcrash,
   kdbusaddons, kiconthemes, kjobwidgets, kio, knotifications, kservice,
   ktextwidgets, kxmlgui, kwidgetsaddons, kwindowsystem
 }:
@@ -14,6 +14,7 @@ kdeApp {
     kiconthemes kjobwidgets kio knotifications kservice ktextwidgets kxmlgui
     kwidgetsaddons kwindowsystem
   ];
+  propagatedBuildInputs = [ gnupg1 ];
   meta = {
     license = [ lib.licenses.gpl2 ];
     maintainers = [ lib.maintainers.ttuegel ];
