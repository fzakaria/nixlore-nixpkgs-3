From: "Guy Chronister" <guychronister@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] djgpp: add alias to djgpp_i586
Date: Sun, 27 Dec 2026 15:31:46 +0000
Message-ID: <608101.patch.cc6cd769a342@nixpkgs.nixlore.dev>
In-Reply-To: <608101@nixpkgs.nixlore.dev>
References: <608101@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608101/commits/cc6cd769a342d0bd2447943c96a283b061af7d33
X-GitHub-Login: guylamar2006
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix      | 1 +
 pkgs/top-level/all-packages.nix | 2 --
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index ff63e970d487..edc82f4797c5 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -775,6 +775,7 @@ mapAliases {
   disk-inventory-x = throw "disk-inventory-x has been removed as it only supported x86_64-darwin"; # Added 2026-07-12
   DisnixWebService = warnAlias "'DisnixWebService' has been renamed to 'disnix-web-service'" disnix-web-service; # Added 2026-01-14
   distant = throw "'distant' has been removed as it is no longer maintained"; # Added 2026-12-21
+  djgpp = warnAlias "'djgpp' has been renamed to 'djgpp_i586'" djgpp_i586; # Added 2026-12-27
   djmount = throw "'djmount' has been removed as it is no longer maintained"; # Added 2026-05-19
   djvu2pdf = throw "'djvu2pdf' has been removed as it was unmaintained"; # Added 2026-09-20
   dleyna-connector-dbus = throw "'dleyna-connector-dbus' has been renamed to/replaced by 'dleyna'"; # Converted to throw 2025-10-27
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 2513ea78bce9..6cb77247abc0 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -332,8 +332,6 @@ with pkgs;
 
   dinghy = with python3Packages; toPythonApplication dinghy;
 
-  djgpp = djgpp_i586;
-
   dnf-plugins-core = with python3Packages; toPythonApplication dnf-plugins-core;
 
   dnf4 = python3Packages.callPackage ../development/python-modules/dnf4/wrapper.nix { };
