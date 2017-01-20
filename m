From: "Pascal Bach" <pascal.bach@nextrem.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ark: add security patch for CVE-2017-5330
Date: Fri, 20 Jan 2017 17:22:08 +0000
Message-ID: <22007.patch.47281aca16aa@nixpkgs.nixlore.dev>
In-Reply-To: <22007@nixpkgs.nixlore.dev>
References: <22007@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22007/commits/47281aca16aa20a78d9db1a5b867068ea960f577
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/kde-5/applications/ark/default.nix | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/pkgs/desktops/kde-5/applications/ark/default.nix b/pkgs/desktops/kde-5/applications/ark/default.nix
index 249027570663..a2b9a076cb02 100644
--- a/pkgs/desktops/kde-5/applications/ark/default.nix
+++ b/pkgs/desktops/kde-5/applications/ark/default.nix
@@ -7,7 +7,10 @@
   kservice, kpty, kwidgetsaddons, libarchive,
 
   # Archive tools
-  p7zip, unrar, unzipNLS, zip
+  p7zip, unrar, unzipNLS, zip,
+
+  # CVE fixe
+  fetchpatch
 }:
 
 let
@@ -21,6 +24,12 @@ let
         khtml ki18n kio karchive kconfig kcrash kdbusaddons kiconthemes kservice
         kpty kwidgetsaddons libarchive
       ];
+      patches = [
+        (fetchpatch { # CVE-2017-5330
+          url = "https://github.com/KDE/ark/commit/49ce94df19607e234525afda5ad4190ce35300c3.patch";
+          sha256 = "06yvdn6m6fniyc798wbdyc9bzma230xafylx39bz9mhzfnypvfj8";
+        })
+      ];
       postInstall =
         let
           PATH = lib.makeBinPath [
