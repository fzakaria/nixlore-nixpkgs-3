From: "Brandon Black" <freedom@reardencode.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Improve ntpd documentation
Date: Mon, 19 Nov 2018 17:59:57 +0000
Message-ID: <50762.patch.e8b5b00774ca@nixpkgs.nixlore.dev>
In-Reply-To: <50762@nixpkgs.nixlore.dev>
References: <50762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50762/commits/e8b5b00774ca8084f269bfbe06bc51714590cf29
X-GitHub-Login: reardencode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ntpd.nix | 16 ++++++++++++----
 1 file changed, 12 insertions(+), 4 deletions(-)

diff --git a/nixos/modules/services/networking/ntpd.nix b/nixos/modules/services/networking/ntpd.nix
index 1cb72eb2a5dc..d2e4c8e3745d 100644
--- a/nixos/modules/services/networking/ntpd.nix
+++ b/nixos/modules/services/networking/ntpd.nix
@@ -40,8 +40,9 @@ in
       enable = mkOption {
         default = false;
         description = ''
-          Whether to synchronise your machine's time using the NTP
-          protocol.
+          Whether to synchronise your machine's time using ntpd.
+
+          Disables systemd.timesyncd if enabled.
         '';
       };
 
@@ -49,7 +50,11 @@ in
         type = types.listOf types.str;
         description = ''
           The restriction flags to be set by default.
-          As recommended by 6.5.1.1.3 "No" of http://support.ntp.org/bin/view/Support/AccessRestrictions
+
+          The default flags prevent external hosts from using ntpd as a DDoS
+          reflector, seting system time, and querying OS/ntpd version.
+          As recommended by 6.5.1.1.3 "No" of
+          http://support.ntp.org/bin/view/Support/AccessRestrictions
         '';
         default = [ "limited" "kod" "nomodify" "notrap" "noquery" "nopeer" ];
       };
@@ -58,7 +63,9 @@ in
         type = types.listOf types.str;
         description = ''
           The restriction flags to be set on source.
-          This allows peers to be added by ntpd from configured pool(s), but not by other means.
+
+          The default flags allow peers to be added by ntpd from configured
+          pool(s), but not by other means.
         '';
         default = [ "limited" "kod" "nomodify" "notrap" "noquery" ];
       };
@@ -73,6 +80,7 @@ in
       extraFlags = mkOption {
         type = types.listOf types.str;
         description = "Extra flags passed to the ntpd command.";
+        example = ''[ "--interface=eth0" ]'';
         default = [];
       };
 
