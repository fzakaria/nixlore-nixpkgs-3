From: "LRFLEW" <LRFLEW@aol.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/nix-ssh-serve: add nix.sshServe.keyFiles option
Date: Fri, 01 Jan 2027 05:10:24 +0000
Message-ID: <610055.patch.07eb8840e6f4@nixpkgs.nixlore.dev>
In-Reply-To: <610055@nixpkgs.nixlore.dev>
References: <610055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610055/commits/07eb8840e6f4d28fabf27c976464fa3c5860d36f
X-GitHub-Login: LRFLEW
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/misc/nix-ssh-serve.nix | 14 +++++++++++---
 1 file changed, 11 insertions(+), 3 deletions(-)

diff --git a/nixos/modules/services/misc/nix-ssh-serve.nix b/nixos/modules/services/misc/nix-ssh-serve.nix
index 3b09ca0f1be0..052c81997ab1 100644
--- a/nixos/modules/services/misc/nix-ssh-serve.nix
+++ b/nixos/modules/services/misc/nix-ssh-serve.nix
@@ -39,7 +39,13 @@ in
         type = lib.types.listOf lib.types.str;
         default = [ ];
         example = [ "ssh-dss AAAAB3NzaC1k... alice@example.org" ];
-        description = "A list of SSH public keys allowed to access the binary cache via SSH.";
+        description = "A list of verbatim OpenSSH public keys allowed to access the binary cache via SSH.";
+      };
+
+      keyFiles = lib.mkOption {
+        type = lib.types.listOf lib.types.path;
+        default = [ ];
+        description = "A list of files each containing one OpenSSH public key allowed to access the binary cache via SSH.";
       };
 
       protocol = lib.mkOption {
@@ -80,7 +86,9 @@ in
       Match All
     '';
 
-    users.users.nix-ssh.openssh.authorizedKeys.keys = cfg.keys;
-
+    users.users.nix-ssh.openssh.authorizedKeys = {
+      keys = cfg.keys;
+      keyFiles = cfg.keyFiles;
+    };
   };
 }
