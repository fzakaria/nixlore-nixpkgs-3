From: "Silvan Mosberger" <infinisil@icloud.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] znapzend service: Added default for logTo
Date: Sun, 21 May 2017 11:01:28 +0000
Message-ID: <25960.patch.dc9f2f252766@nixpkgs.nixlore.dev>
In-Reply-To: <25960@nixpkgs.nixlore.dev>
References: <25960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25960/commits/dc9f2f2527667b51ac5a5fa018d21cfdbeee912f
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/backup/znapzend.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/backup/znapzend.nix b/nixos/modules/services/backup/znapzend.nix
index f63e23e32e27..b69209ba69b8 100644
--- a/nixos/modules/services/backup/znapzend.nix
+++ b/nixos/modules/services/backup/znapzend.nix
@@ -19,7 +19,7 @@ in
 
       logTo = mkOption {
         type = types.str;
-        default = "";
+        default = "syslog::daemon";
         example = "/var/log/znapzend.log";
         description = "Where to log to (syslog::&lt;facility&gt; or &lt;filepath&gt;).";
       };
