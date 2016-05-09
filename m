From: "Christian Zagrodnick" <cz@flyingcircus.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] fix mac addresses to match udev rules
Date: Mon, 09 May 2016 09:03:52 +0000
Message-ID: <15315.patch.f1d9728312ed@nixpkgs.nixlore.dev>
In-Reply-To: <15315@nixpkgs.nixlore.dev>
References: <15315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15315/commits/f1d9728312ed8161e5573973e99a44aceb5db1a3
X-GitHub-Login: zagy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This way we get the interfaces named again. Yey.
---
 nixos/modules/flyingcircus/Vagrantfile | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/flyingcircus/Vagrantfile b/nixos/modules/flyingcircus/Vagrantfile
index d8075b9292d3..e0ef102d5675 100644
--- a/nixos/modules/flyingcircus/Vagrantfile
+++ b/nixos/modules/flyingcircus/Vagrantfile
@@ -9,8 +9,8 @@ Vagrant.configure("2") do |config|
 
   config.vm.synced_folder "../../../", "/root/nixpkgs"
 
-  config.vm.network "private_network", mac: "100000021225", ip: "192.168.12.146"
-  config.vm.network "private_network", mac: "100000031225", ip: "192.168.13.146"
+  config.vm.network "private_network", mac: "020000021225", ip: "192.168.12.146"
+  config.vm.network "private_network", mac: "020000031225", ip: "192.168.13.146"
 
   config.vm.provision :shell, :inline => <<SCRIPT
     cp /root/nixpkgs/nixos/modules/flyingcircus/vagrant-provision.nix /etc/nixos/local.nix
