From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] fixup: fix the build output name
Date: Thu, 19 Dec 2019 22:44:43 +0000
Message-ID: <76071.patch.686125dbf9e1@nixpkgs.nixlore.dev>
In-Reply-To: <76071@nixpkgs.nixlore.dev>
References: <76071@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76071/commits/686125dbf9e1b5e933d3e74a7843bd9b1939d272
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/vagrant-virtualbox-image.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
index d2696f47e9d1..b193b393ccd9 100644
--- a/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
+++ b/nixos/modules/virtualisation/vagrant-virtualbox-image.nix
@@ -12,7 +12,7 @@
 
   # generate the box v1 format which is much easier to generate
   # https://www.vagrantup.com/docs/boxes/format.html
-  system.build.virtualboxVagrant = pkgs.runCommand
+  system.build.vagrantVirtualbox = pkgs.runCommand
     "virtualbox-vagrant.box"
     {}
     ''
