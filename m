From: "Daniel Rutz" <info@danielrutz.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/sshd: Use port type instead of int
Date: Thu, 18 Oct 2018 21:56:52 +0000
Message-ID: <48687.patch.c98a7bf8f284@nixpkgs.nixlore.dev>
In-Reply-To: <48687@nixpkgs.nixlore.dev>
References: <48687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48687/commits/c98a7bf8f284f278da1d7af23705ba232125f507
X-GitHub-Login: danielrutz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change leads to an additional check of the port number at build time, making invalid port values impossible.
---
 nixos/modules/services/networking/ssh/sshd.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/networking/ssh/sshd.nix b/nixos/modules/services/networking/ssh/sshd.nix
index c16fbe8a52fa..5fab79f1b3d7 100644
--- a/nixos/modules/services/networking/ssh/sshd.nix
+++ b/nixos/modules/services/networking/ssh/sshd.nix
@@ -130,7 +130,7 @@ in
       };
 
       ports = mkOption {
-        type = types.listOf types.int;
+        type = types.listOf types.port;
         default = [22];
         description = ''
           Specifies on which ports the SSH daemon listens.
