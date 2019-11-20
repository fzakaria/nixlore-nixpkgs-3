From: "Kirill Boltaev" <aske@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] virt-manager: remove redundant namePrefix assignment
Date: Wed, 20 Nov 2019 12:36:40 +0000
Message-ID: <73813.patch.0072e70d3501@nixpkgs.nixlore.dev>
In-Reply-To: <73813@nixpkgs.nixlore.dev>
References: <73813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73813/commits/0072e70d3501ad8386cdc64300446daf2d94fcc7
X-GitHub-Login: aske
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

buildPythonApplication does namePrefix = ""
---
 pkgs/applications/virtualization/virt-manager/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index 83f7ff3fda1a..04419ce6c478 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -12,7 +12,6 @@ with stdenv.lib;
 python3Packages.buildPythonApplication rec {
   name = "virt-manager-${version}";
   version = "2.2.1";
-  namePrefix = "";
 
   src = fetchurl {
     url = "http://virt-manager.org/download/sources/virt-manager/${name}.tar.gz";
