From: "Alexei Robyn" <shados@shados.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos: ensure TERMINFO is set before user shells are run
Date: Wed, 11 May 2016 12:30:11 +0000
Message-ID: <15384.patch.ce7a544b92c5@nixpkgs.nixlore.dev>
In-Reply-To: <15384@nixpkgs.nixlore.dev>
References: <15384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/15384/commits/ce7a544b92c5d22db028f5f3fe0d82e260a9ffd7
X-GitHub-Login: Shados
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/config/shells-environment.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/nixos/modules/config/shells-environment.nix b/nixos/modules/config/shells-environment.nix
index 9642981803bf..89b8a04b5e7c 100644
--- a/nixos/modules/config/shells-environment.nix
+++ b/nixos/modules/config/shells-environment.nix
@@ -150,6 +150,10 @@ in
 
     system.build.binsh = pkgs.bashInteractive;
 
+    # Ensure TERMINFO is set appropriately *before* user shells are run,
+    # as they may depend on it
+    environment.sessionVariables.TERMINFO = "/run/current-system/sw/share/terminfo";
+
     # Set session variables in the shell as well. This is usually
     # unnecessary, but it allows changes to session variables to take
     # effect without restarting the session (e.g. by opening a new
