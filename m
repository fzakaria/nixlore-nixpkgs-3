From: "Yiyu Zhou" <yiyu@yiyuzhou.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] networkmanager-strongswan: enable strictDeps and structuredAttrs
Date: Mon, 21 Dec 2026 12:49:19 +0000
Message-ID: <605510.patch.351ddba00fc3@nixpkgs.nixlore.dev>
In-Reply-To: <605510@nixpkgs.nixlore.dev>
References: <605510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605510/commits/351ddba00fc3a4219b647c8b8f80d9e9b413eadb
X-GitHub-Login: yzhou216
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: T3 Code (Claude Opus 5.5)
---
 pkgs/by-name/ne/networkmanager-strongswan/package.nix | 6 ++++++
 1 file changed, 6 insertions(+)

diff --git a/pkgs/by-name/ne/networkmanager-strongswan/package.nix b/pkgs/by-name/ne/networkmanager-strongswan/package.nix
index 5356a0c52696..10a516615e95 100644
--- a/pkgs/by-name/ne/networkmanager-strongswan/package.nix
+++ b/pkgs/by-name/ne/networkmanager-strongswan/package.nix
@@ -2,6 +2,7 @@
   stdenv,
   lib,
   fetchurl,
+  glib,
   intltool,
   pkg-config,
   networkmanager,
@@ -22,7 +23,12 @@ stdenv.mkDerivation (finalAttrs: {
     sha256 = "sha256-OpHK38x8dGFkcLKw+A203BfxAzYrOG7XY0edhQBQG2c=";
   };
 
+  strictDeps = true;
+  __structuredAttrs = true;
+
   nativeBuildInputs = [
+    glib # glib-compile-resources
+    gtk4 # gtk4-builder-tool
     intltool
     pkg-config
   ];
