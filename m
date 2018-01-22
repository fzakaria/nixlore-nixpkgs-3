From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/8] gnome-vfs-2.24.4: pin to openssl 1.0.x
Date: Mon, 22 Jan 2018 08:25:01 +0000
Message-ID: <34134.patch.f81932f523f7@nixpkgs.nixlore.dev>
In-Reply-To: <34134@nixpkgs.nixlore.dev>
References: <34134@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34134/commits/f81932f523f7759f42af2c8df7c6f048214ff2d1
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-2/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome-2/default.nix b/pkgs/desktops/gnome-2/default.nix
index 4fec962f16d8..2d92a7651beb 100644
--- a/pkgs/desktops/gnome-2/default.nix
+++ b/pkgs/desktops/gnome-2/default.nix
@@ -1,5 +1,6 @@
-{ callPackage, self, stdenv, gettext, gvfs, libunique, bison2
-, libstartup_notification, overrides ? {} }:
+{ callPackage, self, stdenv, gettext, gvfs, libunique, bison2, openssl_1_0_2
+, libstartup_notification, overrides ? {}
+}:
 
 let overridden = set // overrides; set = with overridden; {
   # Backward compatibility.
@@ -50,7 +51,7 @@ let overridden = set // overrides; set = with overridden; {
   gnome_python_desktop = callPackage ./bindings/gnome-python-desktop { };
   python_rsvg = overridden.gnome_python_desktop;
 
-  gnome_vfs = callPackage ./platform/gnome-vfs { };
+  gnome_vfs = callPackage ./platform/gnome-vfs { openssl = openssl_1_0_2; };
 
   gnome_vfs_monikers = callPackage ./platform/gnome-vfs-monikers { };
 
