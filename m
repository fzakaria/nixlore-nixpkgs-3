From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] apptainer: 1.6.0 -> 1.6.1
Date: Fri, 01 Jan 2027 23:55:31 +0000
Message-ID: <610364.patch.d7a606d12781@nixpkgs.nixlore.dev>
In-Reply-To: <610364@nixpkgs.nixlore.dev>
References: <610364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610364/commits/d7a606d127816a20bf11c1dc04701d880c47ad27
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/apptainer/apptainer/compare/v1.6.0...v1.6.1

Changelog: https://github.com/apptainer/apptainer/releases/tag/v1.6.1
---
 pkgs/applications/virtualization/singularity/packages.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/applications/virtualization/singularity/packages.nix b/pkgs/applications/virtualization/singularity/packages.nix
index 44473d8004c7..6acf5f2ac79e 100644
--- a/pkgs/applications/virtualization/singularity/packages.nix
+++ b/pkgs/applications/virtualization/singularity/packages.nix
@@ -9,19 +9,19 @@ let
     callPackage
       (import ./generic.nix rec {
         pname = "apptainer";
-        version = "1.6.0";
+        version = "1.6.1";
         projectName = "apptainer";
 
         src = fetchFromGitHub {
           owner = "apptainer";
           repo = "apptainer";
           tag = "v${version}";
-          hash = "sha256-7Z4ihp55Vw8vAa/YONM2LRxZerAf2RJluIG9gZ06u2U=";
+          hash = "sha256-BIHbliP1biex36y0Jy/AxQiNyuQ9ukkuc4QVdZXAxqU=";
         };
 
         # Override vendorHash with overrideAttrs.
         # See https://nixos.org/manual/nixpkgs/unstable/#buildGoModule-vendorHash
-        vendorHash = "sha256-tnesOGZDbPumDshMQ6bPoVBH5BJ0iWAYOKNHqSST1hk=";
+        vendorHash = "sha256-vzFVTshJA7uxLCn8BepG9pnI4PmZ4YjrJL8xyAbzkNs=";
 
         extraDescription = " (previously known as Singularity)";
         extraMeta.homepage = "https://apptainer.org";
