From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 38/59] release-combined.nix: update module tests attribute path
Date: Wed, 31 Aug 2016 05:14:30 +0000
Message-ID: <18142.patch.fe4b55118aa2@nixpkgs.nixlore.dev>
In-Reply-To: <18142@nixpkgs.nixlore.dev>
References: <18142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18142/commits/fe4b55118aa263076ceaeccd6ab95d1ce5db75cb
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/release-combined.nix | 16 ++++++++--------
 1 file changed, 8 insertions(+), 8 deletions(-)

diff --git a/nixos/release-combined.nix b/nixos/release-combined.nix
index 70b29aa23a5b..785d8c48cdd2 100644
--- a/nixos/release-combined.nix
+++ b/nixos/release-combined.nix
@@ -51,7 +51,7 @@ in rec {
         nixos.tests.chromium
         (all nixos.tests.firefox)
         (all nixos.tests.firewall)
-        nixos.tests.gnome3.x86_64-linux # FIXME: i686-linux
+        nixos.tests.module.gnome3.x86_64-linux # FIXME: i686-linux
         (all nixos.tests.installer.lvm)
         (all nixos.tests.installer.luksroot)
         (all nixos.tests.installer.separateBoot)
@@ -71,9 +71,9 @@ in rec {
         (all nixos.tests.hibernate)
         (all nixos.tests.ecryptfs)
         (all nixos.tests.ipv6)
-        (all nixos.tests.i3wm)
-        (all nixos.tests.kde4)
-        (all nixos.tests.kde5)
+        (all nixos.tests.module.i3wm)
+        (all nixos.tests.module.kde4)
+        (all nixos.tests.module.kde5)
         #(all nixos.tests.lightdm)
         (all nixos.tests.login)
         (all nixos.tests.misc)
@@ -90,13 +90,13 @@ in rec {
         (all nixos.tests.networking.scripted.vlan)
         (all nixos.tests.nfs3)
         (all nixos.tests.nfs4)
-        (all nixos.tests.openssh)
+        (all nixos.tests.module.openssh)
         (all nixos.tests.printing)
         (all nixos.tests.proxy)
-        (all nixos.tests.sddm)
+        (all nixos.tests.module.sddm)
         (all nixos.tests.simple)
-        (all nixos.tests.udisks2)
-        (all nixos.tests.xfce)
+        (all nixos.tests.module.udisks2)
+        (all nixos.tests.module.xfce)
 
         nixpkgs.tarball
         (all nixpkgs.emacs)
