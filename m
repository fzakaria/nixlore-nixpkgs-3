From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kernel: enable CONFIG_RTC_SYSTOHC
Date: Tue, 11 Nov 2014 12:35:49 +0000
Message-ID: <4939.patch.a4c13f6ed13a@nixpkgs.nixlore.dev>
In-Reply-To: <4939@nixpkgs.nixlore.dev>
References: <4939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4939/commits/a4c13f6ed13a64ac81f9589dbc4d01fd2da85bdb
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The system time (wall clock) will be stored in the RTC specified by
RTC_HCTOSYS_DEVICE approximately every 11 minutes if userspace reports
synchronized NTP status.
---
 pkgs/os-specific/linux/kernel/common-config.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/os-specific/linux/kernel/common-config.nix b/pkgs/os-specific/linux/kernel/common-config.nix
index 0aaefc2a723e..22cbd1825f95 100644
--- a/pkgs/os-specific/linux/kernel/common-config.nix
+++ b/pkgs/os-specific/linux/kernel/common-config.nix
@@ -249,6 +249,7 @@ with stdenv.lib;
   NET_FC y # Fibre Channel driver support
   PPP_MULTILINK y # PPP multilink support
   PPP_FILTER y
+  RTC_SYSTOHC y # copy (NTP synced) system time to hardware clock
   REGULATOR y # Voltage and Current Regulator Support
   ${optionalString (versionAtLeast version "3.6") ''
     RC_DEVICES? y # Enable IR devices
