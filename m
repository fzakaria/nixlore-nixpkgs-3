From: "Casey Ransom" <casey.ransom@lookout.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hostname error check for fetch-ec2 job
Date: Tue, 02 Jun 2015 00:54:58 +0000
Message-ID: <8126.patch.8fe217dcadf7@nixpkgs.nixlore.dev>
In-Reply-To: <8126@nixpkgs.nixlore.dev>
References: <8126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8126/commits/8fe217dcadf75efa65c16d692240fdd24da32f0c
X-GitHub-Login: cransom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If a hostname generated from EC2 exceeds 64 characters, the job fails
obscurely and ssh keys aren't installed, leaving the instance unusable.
If setting hostname fails, carry on and log a message that you can
inspect when instance is running.
---
 nixos/modules/virtualisation/ec2-data.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/virtualisation/ec2-data.nix b/nixos/modules/virtualisation/ec2-data.nix
index fd062237bb07..24f397b9a41b 100644
--- a/nixos/modules/virtualisation/ec2-data.nix
+++ b/nixos/modules/virtualisation/ec2-data.nix
@@ -36,8 +36,9 @@ with lib;
             wget="wget -q --retry-connrefused -O -"
 
             ${optionalString (config.networking.hostName == "") ''
-              echo "setting host name..."
-              ${pkgs.nettools}/bin/hostname $($wget http://169.254.169.254/1.0/meta-data/hostname)
+              declare hostName="$($wget http://169.254.169.254/1.0/meta-data/hostname)"
+              echo "setting host name to $hostName ..."
+              ${pkgs.nettools}/bin/hostname $hostName || echo "host name set failed with code $?"
             ''}
 
             # Don't download the SSH key if it has already been injected
