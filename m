From: "William A. Kennington III" <william@wkennington.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/13] systemd: Add module path to modules-load
Date: Wed, 19 Mar 2014 09:47:35 +0000
Message-ID: <1985.patch.324748a6695f@nixpkgs.nixlore.dev>
In-Reply-To: <1985@nixpkgs.nixlore.dev>
References: <1985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1985/commits/324748a6695fb754ea0a84b3676e441aa67648c4
X-GitHub-Login: wkennington
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/system/boot/kernel.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/system/boot/kernel.nix b/nixos/modules/system/boot/kernel.nix
index cff7c08579f4..48335bb06bb2 100644
--- a/nixos/modules/system/boot/kernel.nix
+++ b/nixos/modules/system/boot/kernel.nix
@@ -242,6 +242,7 @@ in
           { Type = "oneshot";
             RemainAfterExit = true;
             ExecStart = "${config.systemd.package}/lib/systemd/systemd-modules-load";
+            Environment = "MODULE_DIR=/run/current-system/kernel-modules/lib/modules";
             # Ignore failed module loads.  Typically some of the
             # modules in ‘boot.kernelModules’ are "nice to have but
             # not required" (e.g. acpi-cpufreq), so we don't want to
