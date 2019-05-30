From: "Pierre Bourdon" <delroth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/malloc: apply allocator settings to systemd units
Date: Thu, 30 May 2019 03:12:45 +0000
Message-ID: <62238.patch.9e60eab8f546@nixpkgs.nixlore.dev>
In-Reply-To: <62238@nixpkgs.nixlore.dev>
References: <62238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62238/commits/9e60eab8f546a81feefe32d2ebf03420131f04e6
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This uses systemd's system.conf/user.conf "DefaultEnvironment" feature
to set the allocator's LD_PRELOAD near-globally.
---
 nixos/modules/config/malloc.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/nixos/modules/config/malloc.nix b/nixos/modules/config/malloc.nix
index bc51b9fc573a..dfa86a44a326 100644
--- a/nixos/modules/config/malloc.nix
+++ b/nixos/modules/config/malloc.nix
@@ -91,5 +91,7 @@ in
 
   config = mkIf (cfg.provider != "libc") {
     environment.variables.LD_PRELOAD = providerLibPath;
+    systemd.extraConfig = "DefaultEnvironment=\"LD_PRELOAD=${providerLibPath}\"";
+    systemd.user.extraConfig = "DefaultEnvironment=\"LD_PRELOAD=${providerLibPath}\"";
   };
 }
