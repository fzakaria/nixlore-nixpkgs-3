From: "Patka" <patka@patka.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] intelephense: add updateScript
Date: Fri, 01 Jan 2027 12:18:18 +0000
Message-ID: <610127.patch.8e1891cbaf06@nixpkgs.nixlore.dev>
In-Reply-To: <610127@nixpkgs.nixlore.dev>
References: <610127@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610127/commits/8e1891cbaf0639ef7caaf9185d6ac3ce14107cb6
X-GitHub-Login: patka-123
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/in/intelephense/package.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/by-name/in/intelephense/package.nix b/pkgs/by-name/in/intelephense/package.nix
index 34259cb3b04e..f3ad60edb789 100644
--- a/pkgs/by-name/in/intelephense/package.nix
+++ b/pkgs/by-name/in/intelephense/package.nix
@@ -2,6 +2,7 @@
   lib,
   buildNpmPackage,
   fetchurl,
+  nix-update-script,
 }:
 let
   version = "1.18.5";
@@ -23,6 +24,10 @@ buildNpmPackage {
 
   dontNpmBuild = true;
 
+  passthru.updateScript = nix-update-script {
+    extraArgs = [ "--generate-lockfile" ];
+  };
+
   meta = {
     description = "Professional PHP tooling for any Language Server Protocol capable editor";
     homepage = "https://intelephense.com/";
