From: "Rohan Hart" <rohan.hart@fronde.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: custom wine installations require libkrb5
Date: Sun, 29 Mar 2020 05:36:58 +0000
Message-ID: <83645.patch.1b56b7fd38ed@nixpkgs.nixlore.dev>
In-Reply-To: <83645@nixpkgs.nixlore.dev>
References: <83645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83645/commits/1b56b7fd38edd0c110e9723208bc826205c0815e
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes the error: symbol k5_os_mutex_destroy version krb5support_0_MIT not defined in file libkrb5support.so.0
---
 pkgs/applications/misc/lutris/chrootenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/lutris/chrootenv.nix b/pkgs/applications/misc/lutris/chrootenv.nix
index a3a5d0ce751a..6f8d690779be 100644
--- a/pkgs/applications/misc/lutris/chrootenv.nix
+++ b/pkgs/applications/misc/lutris/chrootenv.nix
@@ -103,7 +103,7 @@ in buildFHSUserEnv {
 
     # WINE
     cups lcms2 mpg123 cairo unixODBC samba4 sane-backends openldap
-    ocl-icd utillinux
+    ocl-icd utillinux libkrb5
 
     # Winetricks
     fribidi
