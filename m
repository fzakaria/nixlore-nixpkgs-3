From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 51/88] nixos/tests/blivet: Add support for HFS+
Date: Sun, 25 Dec 2016 06:10:42 +0000
Message-ID: <21403.patch.1c746cc0392a@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/1c746cc0392ab4a9815441121dbab4ae7cc0eb2c
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is needed for the macefi and HFS tests and I'm adding solely for
the sake of completeness so that we have the biggest test coverage
possible.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/blivet.nix | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/nixos/tests/blivet.nix b/nixos/tests/blivet.nix
index fdfd163f6e49..3d8f19b9a629 100644
--- a/nixos/tests/blivet.nix
+++ b/nixos/tests/blivet.nix
@@ -62,12 +62,14 @@ let
         "dm-raid"
         "dm-snapshot"
         "dm-thin-pool"
+        "hfsplus"
         "zram"
       ];
       boot.supportedFilesystems = [ "btrfs" "jfs" "reiserfs" "xfs" ];
       virtualisation.memorySize = 768;
       virtualisation.emptyDiskImages = [ 10240 ];
-      environment.systemPackages = attrs.extraSystemDeps or [];
+      environment.systemPackages = [ pkgs.hfsprogs ]
+                                ++ (attrs.extraSystemDeps or []);
       fileSystems."/scratch" = {
         device = "/dev/vdb";
         fsType = "ext4";
