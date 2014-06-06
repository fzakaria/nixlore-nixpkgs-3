From: "mgrbyte" <mgrbyte@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-collect-garabage causes recompile of emacs24
Date: Fri, 06 Jun 2014 17:39:45 +0000
Message-ID: <2852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2852
X-GitHub-Login: mgrbyte
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Have the following entries in environment.systemPackages:
    emacs
    (emacs.override { gtk = pkgs.gtk3; })

doing:
  nix-collect-garbage
then:
  nixos-rebuild test/switch

causes emacs24 to be compiled every time.
I'm guessing this is something to do with .elc files needing to be compiled on install (before hashing) ? 

If someone can point me in the right direction will try and write a patch.
Thanks!

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2852
