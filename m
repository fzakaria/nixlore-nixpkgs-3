From: "bricewge" <brice.wge@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] virtmanager: add dconf dependency
Date: Sun, 24 Jun 2018 11:58:51 +0000
Message-ID: <42521.patch.fc49f40590bb@nixpkgs.nixlore.dev>
In-Reply-To: <42521@nixpkgs.nixlore.dev>
References: <42521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42521/commits/fc49f40590bb8c5422becc581e88a0a142e1b961
X-GitHub-Login: bricewge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix #399743480
---
 pkgs/applications/virtualization/virt-manager/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/virtualization/virt-manager/default.nix b/pkgs/applications/virtualization/virt-manager/default.nix
index c7d86ad9fd60..dae00d983f19 100644
--- a/pkgs/applications/virtualization/virt-manager/default.nix
+++ b/pkgs/applications/virtualization/virt-manager/default.nix
@@ -33,6 +33,8 @@ python2Packages.buildPythonApplication rec {
       pygobject3 ipaddr libvirt libxml2 requests
     ];
 
+  propagatedUserEnvPkgs = [ gnome3.dconf ];
+
   patchPhase = ''
     sed -i 's|/usr/share/libvirt/cpu_map.xml|${system-libvirt}/share/libvirt/cpu_map.xml|g' virtinst/capabilities.py
     sed -i "/'install_egg_info'/d" setup.py
