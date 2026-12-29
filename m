From: "Ben Siraphob" <bensiraphob@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] glibmm, gyp, omegat, selinux-refpolicy: fix dead homepages
Date: Tue, 29 Dec 2026 04:37:52 +0000
Message-ID: <608802.patch.78a8d24117b2@nixpkgs.nixlore.dev>
In-Reply-To: <608802@nixpkgs.nixlore.dev>
References: <608802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608802/commits/78a8d24117b2ff54baa2069b2e5db25cc9ba4dd3
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: pi (DeepSeek V4.1 Flash)
---
 pkgs/by-name/gl/glibmm_2_4/package.nix          | 2 +-
 pkgs/by-name/gl/glibmm_2_68/package.nix         | 2 +-
 pkgs/by-name/om/omegat/package.nix              | 2 +-
 pkgs/by-name/se/selinux-refpolicy/package.nix   | 2 +-
 pkgs/development/python-modules/gyp/default.nix | 2 +-
 5 files changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/gl/glibmm_2_4/package.nix b/pkgs/by-name/gl/glibmm_2_4/package.nix
index 9801de790a8c..1f054782b5a6 100644
--- a/pkgs/by-name/gl/glibmm_2_4/package.nix
+++ b/pkgs/by-name/gl/glibmm_2_4/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
   meta = {
     description = "C++ interface to the GLib library";
 
-    homepage = "https://gtkmm.org/";
+    homepage = "https://gitlab.gnome.org/GNOME/glibmm";
 
     license = lib.licenses.lgpl2Plus;
 
diff --git a/pkgs/by-name/gl/glibmm_2_68/package.nix b/pkgs/by-name/gl/glibmm_2_68/package.nix
index 1b6cb629cdec..92f9678303b1 100644
--- a/pkgs/by-name/gl/glibmm_2_68/package.nix
+++ b/pkgs/by-name/gl/glibmm_2_68/package.nix
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "C++ interface to the GLib library";
-    homepage = "https://gtkmm.org/";
+    homepage = "https://gitlab.gnome.org/GNOME/glibmm";
     license = lib.licenses.lgpl2Plus;
     teams = [ lib.teams.gnome ];
     platforms = lib.platforms.unix;
diff --git a/pkgs/by-name/om/omegat/package.nix b/pkgs/by-name/om/omegat/package.nix
index a521cc3c5544..4dc49e085e04 100644
--- a/pkgs/by-name/om/omegat/package.nix
+++ b/pkgs/by-name/om/omegat/package.nix
@@ -44,7 +44,7 @@ stdenv.mkDerivation {
       tool with fuzzy matching, translation memory, keyword search, glossaries, and
       translation leveraging into updated projects.
     '';
-    homepage = "https://www.omegat.org/";
+    homepage = "https://sourceforge.net/projects/omegat/";
     sourceProvenance = with lib.sourceTypes; [ binaryBytecode ];
     license = lib.licenses.gpl3Plus;
     maintainers = with lib.maintainers; [ t184256 ];
diff --git a/pkgs/by-name/se/selinux-refpolicy/package.nix b/pkgs/by-name/se/selinux-refpolicy/package.nix
index e57d9a84d808..6821df1919ca 100644
--- a/pkgs/by-name/se/selinux-refpolicy/package.nix
+++ b/pkgs/by-name/se/selinux-refpolicy/package.nix
@@ -54,7 +54,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   meta = {
     description = "SELinux Reference Policy v2";
-    homepage = "http://userspace.selinuxproject.org";
+    homepage = "https://github.com/SELinuxProject/refpolicy";
     platforms = lib.platforms.linux;
     inherit (semodule-utils.meta) maintainers;
     license = lib.licenses.gpl2Only;
diff --git a/pkgs/development/python-modules/gyp/default.nix b/pkgs/development/python-modules/gyp/default.nix
index 9d7fe03783d8..cc57da1c399b 100644
--- a/pkgs/development/python-modules/gyp/default.nix
+++ b/pkgs/development/python-modules/gyp/default.nix
@@ -42,7 +42,7 @@ buildPythonPackage {
   meta = {
     description = "Tool to generate native build files";
     mainProgram = "gyp";
-    homepage = "https://gyp.gsrc.io";
+    homepage = "https://chromium.googlesource.com/external/gyp";
     license = lib.licenses.bsd3;
     maintainers = [ ];
   };
