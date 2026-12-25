From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] nixos/etc-overlay: always mount /.rw-etc in the initrd
Date: Fri, 25 Dec 2026 16:47:51 +0000
Message-ID: <607292.patch.eaa08a5774e1@nixpkgs.nixlore.dev>
In-Reply-To: <607292@nixpkgs.nixlore.dev>
References: <607292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607292/commits/eaa08a5774e16c1b566f50e2a8aa19d9b53b19ec
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/lib/utils.nix                            | 1 +
 nixos/tests/activation/etc-overlay-mutable.nix | 1 -
 2 files changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/lib/utils.nix b/nixos/lib/utils.nix
index 224d7ad90330..4c57ac5d306d 100644
--- a/nixos/lib/utils.nix
+++ b/nixos/lib/utils.nix
@@ -93,6 +93,7 @@ let
       "/var/lib"
       "/var/lib/nixos"
       "/etc"
+      "/.rw-etc"
       "/usr"
     ];
     fsNeededForBoot = fs: fs.neededForBoot || elem fs.mountPoint pathsNeededForBoot;
diff --git a/nixos/tests/activation/etc-overlay-mutable.nix b/nixos/tests/activation/etc-overlay-mutable.nix
index c011bfaf1b92..d153192b987f 100644
--- a/nixos/tests/activation/etc-overlay-mutable.nix
+++ b/nixos/tests/activation/etc-overlay-mutable.nix
@@ -49,7 +49,6 @@
         device = "/dev/vdb";
         fsType = "ext4";
         autoFormat = true;
-        neededForBoot = true;
       };
       # Without this delay the mount can win the race by chance.
       boot.initrd.systemd.services.delay-rw-etc = {
