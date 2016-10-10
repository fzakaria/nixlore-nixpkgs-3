From: "zimbatm" <zimbatm@zimbatm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] x11 module: don't restart the display manager indefinitely
Date: Mon, 10 Oct 2016 08:26:06 +0000
Message-ID: <19418.patch.a7945db45262@nixpkgs.nixlore.dev>
In-Reply-To: <19418@nixpkgs.nixlore.dev>
References: <19418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19418/commits/a7945db4526230a2e7c32b2fb4224d633111528f
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If the display managers crashes continuously in loops it prevents the
user from switching to the console and try to fix things. Especially
when using the "auto" display manager it can happen quite easily.
---
 nixos/modules/services/x11/xserver.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/services/x11/xserver.nix b/nixos/modules/services/x11/xserver.nix
index ec2f3a4f8bb1..6640d0a66a1a 100644
--- a/nixos/modules/services/x11/xserver.nix
+++ b/nixos/modules/services/x11/xserver.nix
@@ -539,6 +539,10 @@ in
           Restart = "always";
           RestartSec = "200ms";
           SyslogIdentifier = "display-manager";
+          # Stop restarting if the display manager stops (crashes) 3 times
+          # in 3 seconds.
+          StartLimitInterval = "3s";
+          StartLimitBurst = "3";
         };
       };
 
