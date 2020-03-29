From: "Rohan Hart" <rohan.hart@fronde.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lutris: custom wine installations require libkrb5
Date: Sun, 29 Mar 2020 07:58:28 +0000
Message-ID: <83655.patch.042c7f3001f3@nixpkgs.nixlore.dev>
In-Reply-To: <83655@nixpkgs.nixlore.dev>
References: <83655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83655/commits/042c7f3001f336426699bfd60d515efc6797285f
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes the error: symbol k5_os_mutex_destroy version krb5support_0_MIT not defined in file libkrb5support.so.0

(cherry picked from commit 41fe7dbedff0d9d77a55fe8f1d153bae384659e1)
---
 pkgs/applications/misc/lutris/chrootenv.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/misc/lutris/chrootenv.nix b/pkgs/applications/misc/lutris/chrootenv.nix
index 5b9bb925a4e6..29883a5e516d 100644
--- a/pkgs/applications/misc/lutris/chrootenv.nix
+++ b/pkgs/applications/misc/lutris/chrootenv.nix
@@ -103,7 +103,7 @@ in buildFHSUserEnv {
 
     # WINE
     cups lcms2 mpg123 cairo unixODBC samba4 sane-backends openldap
-    ocl-icd utillinux
+    ocl-icd utillinux libkrb5
 
     # Winetricks
     fribidi
