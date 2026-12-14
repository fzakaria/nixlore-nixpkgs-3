From: "b-rodrigues" <brodriguesco@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rPackages: fix UTF-8 locale builds
Date: Mon, 14 Dec 2026 19:59:14 +0000
Message-ID: <602455.patch.be97b9f50e04@nixpkgs.nixlore.dev>
In-Reply-To: <602455@nixpkgs.nixlore.dev>
References: <602455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602455/commits/be97b9f50e04eadf947725fe80efd6b3d34dc481
X-GitHub-Login: b-rodrigues
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

beautils, bnviewer, OdysseusPathwayModule, FeNEU, blisa, statuser
---
 pkgs/development/r-modules/default.nix | 36 ++++++++++++++++++++++++++
 1 file changed, 36 insertions(+)

diff --git a/pkgs/development/r-modules/default.nix b/pkgs/development/r-modules/default.nix
index f992bde43a71..24142f1595fa 100644
--- a/pkgs/development/r-modules/default.nix
+++ b/pkgs/development/r-modules/default.nix
@@ -2393,6 +2393,12 @@ let
       };
     });
 
+    FeNEU = old.FeNEU.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     FlexReg = old.FlexReg.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
@@ -2451,6 +2457,12 @@ let
       };
     });
 
+    OdysseusPathwayModule = old.OdysseusPathwayModule.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     OpenMx = old.OpenMx.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
@@ -2760,6 +2772,24 @@ let
       enableParallelBuilding = false;
     });
 
+    beautils = old.beautils.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
+    blisa = old.blisa.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
+    bnviewer = old.bnviewer.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     cbq = old.cbq.overrideAttrs (attrs: {
       env = (attrs.env or { }) // {
         # needed to avoid "log limit exceeded" on Hydra
@@ -3284,6 +3314,12 @@ let
       '';
     });
 
+    statuser = old.statuser.overrideAttrs (attrs: {
+      env = attrs.env or { } // {
+        LC_ALL = if stdenv.hostPlatform.isDarwin then "en_US.UTF-8" else "C.UTF-8";
+      };
+    });
+
     symengine = old.symengine.overrideAttrs (_: {
       preConfigure = ''
         rm configure
