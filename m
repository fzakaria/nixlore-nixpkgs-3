From: "Gregor Kleen" <gkleen@yggdrasil.li>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] das_watchdog: fix service type
Date: Thu, 09 Mar 2017 15:15:42 +0000
Message-ID: <23668.patch.899fd868ea49@nixpkgs.nixlore.dev>
In-Reply-To: <23668@nixpkgs.nixlore.dev>
References: <23668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23668/commits/899fd868ea49d9a9835821f60ea58e8e701e280e
X-GitHub-Login: gkleen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/das_watchdog.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/das_watchdog.nix b/nixos/modules/services/monitoring/das_watchdog.nix
index 6e2653836d5e..88ca3a9227d2 100644
--- a/nixos/modules/services/monitoring/das_watchdog.nix
+++ b/nixos/modules/services/monitoring/das_watchdog.nix
@@ -25,7 +25,7 @@ in {
       wantedBy = [ "multi-user.target" ];
       serviceConfig = {
         User = "root";
-        Type = "oneshot";
+        Type = "simple";
         ExecStart = "${das_watchdog}/bin/das_watchdog";
         RemainAfterExit = true;
       };
