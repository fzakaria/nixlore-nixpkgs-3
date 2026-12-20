From: "Skye Soss" <skye@soss.website>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/15] nixos/systemd.coredump: add kernel version conditions
Date: Sun, 20 Dec 2026 22:54:48 +0000
Message-ID: <605251.patch.1726fa6213be@nixpkgs.nixlore.dev>
In-Reply-To: <605251@nixpkgs.nixlore.dev>
References: <605251@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605251/commits/1726fa6213bef221bd649e96d65047c837e19cd9
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220225448.i7d_ZzgYU4ya8Gui0PDXzf-eV0ImYUXcScyEBBQxFPc@z>

systemd-coredumpd.service and systemd-coredump-register.service should
only be enabled on Linux kernel versions >= 6.19. This is implemented
with ExecCondition=, but systemd 262.x does not properly handle the
created dependency chains, resulting in boot failures.

Upstream systemd rejected ConditionKernelVersion=, as older kernels can
backport these changes. But this is the best workaround for the systemd
bug for the time being.

Fixes c025c931eb6247e1937f89c437bfa5a50cb981ae
---
 nixos/modules/system/boot/systemd/coredump.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/system/boot/systemd/coredump.nix b/nixos/modules/system/boot/systemd/coredump.nix
index 99b37c0ae497..58597988a930 100644
--- a/nixos/modules/system/boot/systemd/coredump.nix
+++ b/nixos/modules/system/boot/systemd/coredump.nix
@@ -57,6 +57,10 @@ in
 
       systemd.services.systemd-coredumpd.wantedBy = [ "sysinit.target" ];
 
+      # Temporary fix for systemd bug, see https://github.com/NixOS/nixpkgs/pull/598220
+      systemd.services.systemd-coredumpd.unitConfig.ConditionKernelVersion = ">=6.19";
+      systemd.services.systemd-coredump-register.unitConfig.ConditionKernelVersion = ">=6.19";
+
       environment.etc = {
         "systemd/coredump.conf".text = utils.systemdUtils.lib.settingsToSections cfg.settings;
 
