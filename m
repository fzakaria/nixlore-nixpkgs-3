From: "Heitham Omar" <hhomar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnupg: Fix, set current tty in interactive shell
Date: Sun, 21 Oct 2018 10:15:24 +0000
Message-ID: <48772.patch.433ea7bf3a7b@nixpkgs.nixlore.dev>
In-Reply-To: <48772@nixpkgs.nixlore.dev>
References: <48772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48772/commits/433ea7bf3a7bebe465f703c0d1b4d8abe69cb998
X-GitHub-Login: hhomar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

GPG_TTY was not being set to the current tty, breaking pinentry-tty/pinentry-curses.
---
 nixos/modules/programs/gnupg.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/gnupg.nix b/nixos/modules/programs/gnupg.nix
index addc9dcca87e..b01de9efaa5e 100644
--- a/nixos/modules/programs/gnupg.nix
+++ b/nixos/modules/programs/gnupg.nix
@@ -77,7 +77,7 @@ in
 
     systemd.packages = [ pkgs.gnupg ];
 
-    environment.extraInit = ''
+    environment.interactiveShellInit = ''
       # Bind gpg-agent to this TTY if gpg commands are used.
       export GPG_TTY=$(tty)
 
