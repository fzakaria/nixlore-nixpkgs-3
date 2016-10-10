From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] x11 module: fix display manager restart timeouts
Date: Mon, 10 Oct 2016 08:26:07 +0000
Message-ID: <19418.patch.883098226ad5@nixpkgs.nixlore.dev>
In-Reply-To: <19418@nixpkgs.nixlore.dev>
References: <19418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19418/commits/883098226ad55182a83f190dccb780cf59d9bfd5
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It takes more than 1 second to boot the X server.
---
 nixos/modules/services/x11/xserver.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index 6640d0a66a1a..e34f0c216639 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -539,9 +539,9 @@ in
           Restart = "always";
           RestartSec = "200ms";
           SyslogIdentifier = "display-manager";
-          # Stop restarting if the display manager stops (crashes) 3 times
-          # in 3 seconds.
-          StartLimitInterval = "3s";
+          # Stop restarting if the display manager stops (crashes) 2 times
+          # in one minute. Starting X typically takes 3-4s.
+          StartLimitInterval = "30s";
           StartLimitBurst = "3";
         };
       };
