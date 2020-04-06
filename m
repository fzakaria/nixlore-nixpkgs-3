From: "Rohan Hart" <rohan.hart@fronde.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Lutris using Proton 5 depends on libselinux
Date: Mon, 06 Apr 2020 02:55:45 +0000
Message-ID: <84420.patch.2d05e1578122@nixpkgs.nixlore.dev>
In-Reply-To: <84420@nixpkgs.nixlore.dev>
References: <84420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84420/commits/2d05e1578122cd1c7ea5991eadceb01e5f1951ef
X-GitHub-Login: RohanHart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

fixes:
    ImportError: libselinux.so.1
---
 pkgs/applications/misc/lutris/chrootenv.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/applications/misc/lutris/chrootenv.nix b/pkgs/applications/misc/lutris/chrootenv.nix
index 6f8d690779be..e2db330ff41d 100644
--- a/pkgs/applications/misc/lutris/chrootenv.nix
+++ b/pkgs/applications/misc/lutris/chrootenv.nix
@@ -105,6 +105,9 @@ in buildFHSUserEnv {
     cups lcms2 mpg123 cairo unixODBC samba4 sane-backends openldap
     ocl-icd utillinux libkrb5
 
+    # Proton
+    libselinux
+
     # Winetricks
     fribidi
   ] ++ xorgDeps pkgs;
