From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/snapper: clarify cleanupInterval description
Date: Sat, 02 Jan 2027 13:34:12 +0000
Message-ID: <610566.patch.8b2bb81c7256@nixpkgs.nixlore.dev>
In-Reply-To: <610566@nixpkgs.nixlore.dev>
References: <610566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610566/commits/8b2bb81c7256f6baeb595247d75a25bf3d4aa3a3
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/snapper.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/snapper.nix b/nixos/modules/services/misc/snapper.nix
index 8af9ae86c7fb..4d56c37f43a4 100644
--- a/nixos/modules/services/misc/snapper.nix
+++ b/nixos/modules/services/misc/snapper.nix
@@ -193,7 +193,10 @@ in
       type = lib.types.str;
       default = "1h";
       description = ''
-        Cleanup interval.
+        Cleanup interval measured in time while the system is awake.
+        The timer uses `OnUnitActiveSec`, which resets on reboot and pauses
+        while suspended.
+        Cleanup additionally takes place 10 minutes after a reboot.
 
         The format is described in
         {manpage}`systemd.time(7)`.
