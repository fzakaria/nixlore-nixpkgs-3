From: "Peter Hoeg" <peter@hoeg.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] no trigger
Date: Mon, 05 Mar 2018 12:30:06 +0000
Message-ID: <36338.patch.4ce57cef2aa9@nixpkgs.nixlore.dev>
In-Reply-To: <36338@nixpkgs.nixlore.dev>
References: <36338@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36338/commits/4ce57cef2aa9a5b865c2e7688b08d424e49de7e4
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/home-assistant.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/services/misc/home-assistant.nix b/nixos/modules/services/misc/home-assistant.nix
index 48d97efc4aaa..ac37c11106ef 100644
--- a/nixos/modules/services/misc/home-assistant.nix
+++ b/nixos/modules/services/misc/home-assistant.nix
@@ -120,9 +120,6 @@ in {
         ReadWritePaths = "${cfg.configDir}";
         PrivateTmp = true;
       };
-      restartTriggers = [
-        configFile
-      ];
       path = [
         "/run/wrappers" # needed for ping
       ];
