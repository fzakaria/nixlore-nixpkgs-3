From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: In a nix-shell, ghc should ignore user-installed packages that conflict with nix-installed packages
Date: Tue, 14 Nov 2017 22:42:00 +0000
Message-ID: <31674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31674
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've hit a case where a user with packages in their user package db (managed by brew-installed ghc) caused a "shadowed dependencies" error in the nix-shell, even with --pure. This went away when ~/.ghc was moved to ~/.ghc-backup.

cc @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31674
