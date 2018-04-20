From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cloud-init: reduce closure size
Date: Fri, 20 Apr 2018 14:16:44 +0000
Message-ID: <39254.patch.9e43ca5cb4e0@nixpkgs.nixlore.dev>
In-Reply-To: <39254@nixpkgs.nixlore.dev>
References: <39254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39254/commits/9e43ca5cb4e01382d09d233ad4d1b9c1fa4822cb
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We replace cloud-utils by e2fsprog since we only use growpart while
cloud-utils brings also qemu (and more).
---
 pkgs/tools/virtualization/cloud-init/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/virtualization/cloud-init/default.nix b/pkgs/tools/virtualization/cloud-init/default.nix
index 60ccc0f4724a..c59541d11b09 100644
--- a/pkgs/tools/virtualization/cloud-init/default.nix
+++ b/pkgs/tools/virtualization/cloud-init/default.nix
@@ -1,4 +1,4 @@
-{ lib, pythonPackages, fetchurl, kmod, systemd, cloud-utils }:
+{ lib, pythonPackages, fetchurl, kmod, systemd, e2fsprogs }:
 
 let version = "0.7.9";
 
@@ -22,7 +22,7 @@ in pythonPackages.buildPythonApplication rec {
       --replace 'self.init_system = ""' 'self.init_system = "systemd"'
 
     substituteInPlace cloudinit/config/cc_growpart.py \
-      --replace 'util.subp(["growpart"' 'util.subp(["${cloud-utils}/bin/growpart"'
+      --replace 'util.subp(["growpart"' 'util.subp(["${e2fsprogs}/bin/growpart"'
 
     # Argparse is part of python stdlib
     sed -i s/argparse// requirements.txt
