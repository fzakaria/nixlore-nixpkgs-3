From: "Joachim Fasting" <joachifm@fastmail.fm>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] nixos: make the grsec-lock unit depend on the path it writes to
Date: Mon, 02 Mar 2015 07:58:20 +0000
Message-ID: <6624.patch.ccd6f5a3133d@nixpkgs.nixlore.dev>
In-Reply-To: <6624@nixpkgs.nixlore.dev>
References: <6624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6624/commits/ccd6f5a3133d5b67f79242f129e1adc901578499
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The grsec-lock unit fails unless /proc/sys/kernel/grsecurity/grsec_lock
exists and so prevents switching into a new configuration after enabling
grsecurity.sysctl.
---
 nixos/modules/security/grsecurity.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/security/grsecurity.nix b/nixos/modules/security/grsecurity.nix
index d0c7fa6ec288..8775893f531a 100644
--- a/nixos/modules/security/grsecurity.nix
+++ b/nixos/modules/security/grsecurity.nix
@@ -290,6 +290,7 @@ in
       wantedBy        = [ "multi-user.target" ];
       serviceConfig.Type = "oneshot";
       serviceConfig.RemainAfterExit = "yes";
+      unitConfig.ConditionPathIsReadWrite = "/proc/sys/kernel/grsecurity/grsec_lock";
       script = ''
         locked=`cat /proc/sys/kernel/grsecurity/grsec_lock`
         if [ "$locked" == "0" ]; then
