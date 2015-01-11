From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] add newline between ssh_known_host entries; closes #5612
Date: Sun, 11 Jan 2015 20:59:42 +0000
Message-ID: <5715.patch.4a442a0887b2@nixpkgs.nixlore.dev>
In-Reply-To: <5715@nixpkgs.nixlore.dev>
References: <5715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5715/commits/4a442a0887b2447203f5b50267761902d1dbbac8
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index 4db8d1e25450..522e57c43360 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -22,6 +22,7 @@ let
     ${flip concatMapStrings knownHosts (h: ''
       pubkeyfile=${builtins.toFile "host.pub" (if h.publicKey == null then readFile h.publicKeyFile else h.publicKey)}
       ${pkgs.gnused}/bin/sed 's/^/${concatStringsSep "," h.hostNames} /' $pubkeyfile >> "$out"
+      echo "" >> "$out"
     '')}
   '';
 
