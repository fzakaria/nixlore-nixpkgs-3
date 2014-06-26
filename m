From: "Luca Bruno" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/sshd: drop mode from auth keys file. Closes #2559
Date: Thu, 26 Jun 2014 08:18:27 +0000
Message-ID: <3093.patch.a3331eb87b25@nixpkgs.nixlore.dev>
In-Reply-To: <3093@nixpkgs.nixlore.dev>
References: <3093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3093/commits/a3331eb87b25d954766af9652e1415a783dae76c
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/networking/ssh/sshd.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index e4b29a0b9090..b563a781f1d4 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -56,7 +56,6 @@ let
   authKeysFiles = let
     mkAuthKeyFile = u: {
       target = "ssh/authorized_keys.d/${u.name}";
-      mode = "0444";
       source = pkgs.writeText "${u.name}-authorized_keys" ''
         ${concatStringsSep "\n" u.openssh.authorizedKeys.keys}
         ${concatMapStrings (f: readFile f + "\n") u.openssh.authorizedKeys.keyFiles}
