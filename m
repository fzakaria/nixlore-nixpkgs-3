From: "Thomas Tuegel" <ttuegel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Move login shell settings to `environment.loginShellInit`
Date: Mon, 27 Jan 2014 00:03:07 +0000
Message-ID: <1609.patch.12d4fc835a90@nixpkgs.nixlore.dev>
In-Reply-To: <1609@nixpkgs.nixlore.dev>
References: <1609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1609/commits/12d4fc835a909433846c567036dae99bc95939a0
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `shellInit` option was being used for settings that are only
appropriate for login shells.
---
 nixos/modules/programs/shell.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/shell.nix b/nixos/modules/programs/shell.nix
index 8052502c21ea..5a134e6eefc7 100644
--- a/nixos/modules/programs/shell.nix
+++ b/nixos/modules/programs/shell.nix
@@ -20,7 +20,7 @@ in
         l  = "ls -alh";
       };
 
-    environment.shellInit =
+    environment.loginShellInit =
       ''
         # Set up the per-user profile.
         mkdir -m 0755 -p $NIX_USER_PROFILE_DIR
