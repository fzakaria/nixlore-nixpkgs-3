From: "Matej Cotman" <cotman.matej@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] amazon init: set temp nameserver to resolve nixos.org
Date: Wed, 28 Sep 2016 10:13:43 +0000
Message-ID: <19031.patch.8d53fd1906ae@nixpkgs.nixlore.dev>
In-Reply-To: <19031@nixpkgs.nixlore.dev>
References: <19031@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19031/commits/8d53fd1906aeddb7ce3a60354862ec15c88911c3
X-GitHub-Login: matejc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/virtualisation/amazon-init.nix | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/nixos/modules/virtualisation/amazon-init.nix b/nixos/modules/virtualisation/amazon-init.nix
index 7dec6e8f042e..18abdfc038ba 100644
--- a/nixos/modules/virtualisation/amazon-init.nix
+++ b/nixos/modules/virtualisation/amazon-init.nix
@@ -13,6 +13,9 @@ let
 
     userData=/etc/ec2-metadata/user-data
 
+    # set nameserver to anything, it will be later overwritten to correct entry
+    echo "nameserver 8.8.8.8" >> /etc/resolv.conf
+
     if [ -s "$userData" ]; then
 
       # If the user-data looks like it could be a nix expression,
