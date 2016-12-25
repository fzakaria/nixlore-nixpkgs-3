From: "aszlig" <aszlig@redmoonstudios.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 79/88] nixos/tests/blivet: Add mtools and ntfs3g
Date: Sun, 25 Dec 2016 06:11:10 +0000
Message-ID: <21403.patch.135f831370f1@nixpkgs.nixlore.dev>
In-Reply-To: <21403@nixpkgs.nixlore.dev>
References: <21403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21403/commits/135f831370f19a545176af271f85c42e24bbfd0b
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These tools are needed in order to run tests for NTFS and for setting
the serial of a FAT file system after it has been created.

Signed-off-by: aszlig <aszlig@redmoonstudios.org>
---
 nixos/tests/blivet.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/blivet.nix b/nixos/tests/blivet.nix
index 3d8f19b9a629..acf337c2ea5f 100644
--- a/nixos/tests/blivet.nix
+++ b/nixos/tests/blivet.nix
@@ -68,7 +68,7 @@ let
       boot.supportedFilesystems = [ "btrfs" "jfs" "reiserfs" "xfs" ];
       virtualisation.memorySize = 768;
       virtualisation.emptyDiskImages = [ 10240 ];
-      environment.systemPackages = [ pkgs.hfsprogs ]
+      environment.systemPackages = [ pkgs.hfsprogs pkgs.mtools pkgs.ntfs3g ]
                                 ++ (attrs.extraSystemDeps or []);
       fileSystems."/scratch" = {
         device = "/dev/vdb";
