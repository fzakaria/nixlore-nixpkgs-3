From: "Jethro Kuan" <jethrokuan95@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] undo move of udev alias
Date: Thu, 03 Jan 2019 05:09:51 +0000
Message-ID: <53271.patch.aee1985f835b@nixpkgs.nixlore.dev>
In-Reply-To: <53271@nixpkgs.nixlore.dev>
References: <53271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53271/commits/aee1985f835b5f0da96494e2c113d4303aa4d178
X-GitHub-Login: jethrokuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/aliases.nix      | 1 -
 pkgs/top-level/all-packages.nix | 2 ++
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/top-level/aliases.nix b/pkgs/top-level/aliases.nix
index 290e6ade0c03..9a2faab5f48f 100644
--- a/pkgs/top-level/aliases.nix
+++ b/pkgs/top-level/aliases.nix
@@ -326,7 +326,6 @@ mapAliases ({
   truecrypt = veracrypt; # added 2018-10-24
   tshark = wireshark-cli; # added 2018-04-25
   ucsFonts = ucs-fonts; # added 2016-07-15
-  udev = systemd; # added 2019-01-03
   ultrastardx-beta = ultrastardx; # added 2017-08-12
   usb_modeswitch = usb-modeswitch; # added 2016-05-10
   vimbWrapper = vimb; # added 2015-01
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 182ef08fcdf0..7d4176fa249b 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -19136,6 +19136,8 @@ in
 
   uade123 = callPackage ../applications/audio/uade123 {};
 
+  udev = systemd; # TODO: move to aliases.nix
+
   udevil = callPackage ../applications/misc/udevil {};
 
   udiskie = python3Packages.callPackage ../applications/misc/udiskie { };
