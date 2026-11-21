From: "r-vdp" <ramses@well-founded.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/userborn: fix ordering cycle with a separate /var
Date: Sat, 21 Nov 2026 12:05:35 +0000
Message-ID: <591255.patch.2deb82491468@nixpkgs.nixlore.dev>
In-Reply-To: <591255@nixpkgs.nixlore.dev>
References: <591255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591255/commits/2deb824914680f4facedd2fb9dd7b52032b8f994
X-GitHub-Login: r-vdp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

userborn is ordered before systemd-tmpfiles-setup-dev.service, which
is ordered before local-fs-pre.target. StateDirectory=userborn implies
RequiresMountsFor=/var/lib/userborn, so with /var or /var/lib on a
separate mount, userborn is also ordered after that mount. Mounts are
ordered after local-fs-pre.target, so this creates a loop:

  var.mount
    after local-fs-pre.target
    after systemd-tmpfiles-setup-dev.service
    after userborn.service
    after var.mount

Create the directory with mkdir instead. /var and /var/lib are in
pathsNeededForBoot, so the initrd has already mounted them.
---
 nixos/modules/services/system/userborn.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/system/userborn.nix b/nixos/modules/services/system/userborn.nix
index 74ea7ea3c79b..ec191c393ba5 100644
--- a/nixos/modules/services/system/userborn.nix
+++ b/nixos/modules/services/system/userborn.nix
@@ -236,11 +236,14 @@ in
           Type = "oneshot";
           RemainAfterExit = true;
           TimeoutSec = "90s";
-          StateDirectory = "userborn";
 
           ExecStart = "${lib.getExe cfg.package} ${userbornConfigJson} ${cfg.passwordFilesLocation}";
 
           ExecStartPre = lib.mkMerge [
+            # StateDirectory= would order us after var.mount, which is an
+            # ordering cycle. The initrd already mounted /var.
+            [ "${pkgs.coreutils}/bin/mkdir -p ${dirOf previousConfigPath}" ]
+
             (lib.mkIf (cfg.passwordFilesLocation != "/etc") [
               "${pkgs.coreutils}/bin/mkdir -p ${cfg.passwordFilesLocation}"
             ])
