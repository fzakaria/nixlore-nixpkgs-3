From: =?utf-8?q?=C2=B7=F0=90=91=91=F0=90=91=B4=F0=90=91=95=F0=90=91=91?= =?utf-8?q?=F0=90=91=A9=F0=90=91=A4?= <toastal@posteo.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] displaycal: add libxscrnsaver to wrapper
Date: Sun, 20 Dec 2026 16:56:45 +0000
Message-ID: <605121.patch.54b0de18fe91@nixpkgs.nixlore.dev>
In-Reply-To: <605121@nixpkgs.nixlore.dev>
References: <605121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605121/commits/54b0de18fe911ccfb7fe5a29f1970c41d8dcf4c0
X-GitHub-Login: toastal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220165645.F9mhB_TInJI5TC6dV_-oF3ghdi5aLPvIkfDjyWBPqQc@z>

libxscrnsaver added to cover libXss.so missing errors
---
 pkgs/by-name/di/displaycal/package.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/pkgs/by-name/di/displaycal/package.nix b/pkgs/by-name/di/displaycal/package.nix
index 8285a2da27e1..a5f914b0a51c 100644
--- a/pkgs/by-name/di/displaycal/package.nix
+++ b/pkgs/by-name/di/displaycal/package.nix
@@ -9,6 +9,7 @@
   libxrandr,
   libxinerama,
   libxext,
+  libxscrnsaver,
   libx11,
   argyllcms,
 }:
@@ -59,6 +60,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
     libxext
     libxinerama
     libxrandr
+    libxscrnsaver
   ];
 
   # Workaround for eoyilmaz/displaycal-py3#261
@@ -73,6 +75,7 @@ python3.pkgs.buildPythonApplication (finalAttrs: {
   preFixup = ''
     makeWrapperArgs+=(
       ''${gappsWrapperArgs[@]}
+      --prefix LD_LIBRARY_PATH : ${lib.makeLibraryPath [ libxscrnsaver ]}
       --prefix PATH : ${lib.makeBinPath [ argyllcms ]}
       --prefix PYTHONPATH : $PYTHONPATH
     )
