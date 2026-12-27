From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] apptainer-overriden-nixos: 1.6.0 -> 1.6.1
Date: Sun, 27 Dec 2026 17:27:04 +0000
Message-ID: <608139.patch.130fa9e61127@nixpkgs.nixlore.dev>
In-Reply-To: <608139@nixpkgs.nixlore.dev>
References: <608139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608139/commits/130fa9e61127175cfaaad2b2ed1756481e5f2ef8
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
