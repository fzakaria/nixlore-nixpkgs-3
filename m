From: "Jan Fooken" <dev@janvhs.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/10] gnome-initial-setup: remove custom vendor.conf path
Date: Fri, 30 Oct 2026 19:09:17 +0000
Message-ID: <581083.patch.ebbe3e052944@nixpkgs.nixlore.dev>
In-Reply-To: <581083@nixpkgs.nixlore.dev>
References: <581083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581083/commits/ebbe3e05294451d43bd678852d945d38248d00b3
X-GitHub-Login: janvhs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless a custom vendor.conf path is provided, GNOME Initial Setup looks for
the vendor.conf at /etc/gnome-initial-setup/vendor.conf.  Removing the
custom vendor.conf path allows dynamic generation of a vendor configuration
and allows the user to customise the initial setup flow.
---
 pkgs/by-name/gn/gnome-initial-setup/package.nix | 2 +-
 pkgs/by-name/gn/gnome-initial-setup/vendor.conf | 5 -----
 2 files changed, 1 insertion(+), 6 deletions(-)
 delete mode 100644 pkgs/by-name/gn/gnome-initial-setup/vendor.conf

diff --git a/pkgs/by-name/gn/gnome-initial-setup/package.nix b/pkgs/by-name/gn/gnome-initial-setup/package.nix
index 32404946fb52..9b23f091b80e 100644
--- a/pkgs/by-name/gn/gnome-initial-setup/package.nix
+++ b/pkgs/by-name/gn/gnome-initial-setup/package.nix
@@ -85,9 +85,9 @@ stdenv.mkDerivation (finalAttrs: {
   ];
 
   mesonFlags = [
+    "--sysconfdir=/etc"
     "-Dibus=disabled"
     "-Dparental_controls=disabled"
-    "-Dvendor-conf-file=${./vendor.conf}"
   ];
 
   passthru = {
diff --git a/pkgs/by-name/gn/gnome-initial-setup/vendor.conf b/pkgs/by-name/gn/gnome-initial-setup/vendor.conf
deleted file mode 100644
index a06b37e100ed..000000000000
--- a/pkgs/by-name/gn/gnome-initial-setup/vendor.conf
+++ /dev/null
@@ -1,5 +0,0 @@
-# Disable pages not right for NixOS
-# For example user accounts should be preconfigured
-# and we can't modify system time with systemd.
-[pages]
-skip=account;software;password;timezone;
