From: "Ihor Antonov" <ngortheone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Fix kernel panic on ec2 kvm instances caused by io timeout on nvme root volume
Date: Wed, 09 May 2018 15:48:55 +0000
Message-ID: <40230.patch.2370440a0d9e@nixpkgs.nixlore.dev>
In-Reply-To: <40230@nixpkgs.nixlore.dev>
References: <40230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40230/commits/2370440a0d9e7687ae5b4f72d7a055df7b8a8c11
X-GitHub-Login: ngortheone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/maintainers/scripts/ec2/amazon-image.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/maintainers/scripts/ec2/amazon-image.nix b/nixos/maintainers/scripts/ec2/amazon-image.nix
index 972c04453aef..5ab5d400e05c 100644
--- a/nixos/maintainers/scripts/ec2/amazon-image.nix
+++ b/nixos/maintainers/scripts/ec2/amazon-image.nix
@@ -8,6 +8,11 @@ in {
 
   imports = [ ../../../modules/virtualisation/amazon-image.nix ];
 
+  # Required to avoid kernel panics on KVM instances where nvme volume availability can get delayed
+  # https://docs.aws.amazon.com/AWSEC2/latest/UserGuide/nvme-ebs-volumes.html#timeout-nvme-ebs-volumes
+  # TODO change value to 4294967295 when kernel is updated to 4.15 or later
+  config.boot.kernelParams = [ "nvme_core.io_timeout=255" ];
+
   options.amazonImage = {
     name = mkOption {
       type = types.str;
