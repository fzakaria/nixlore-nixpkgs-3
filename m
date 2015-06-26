From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] emacs: Emacs now can access all NixOS info files
Date: Fri, 26 Jun 2015 11:49:23 +0000
Message-ID: <8519@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8519
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS, there is no global `dir` file referencing all `.info` files of the system. NixOS patches the `info` command to make it work (see `<nixpkgs>/nixos/modules/programs/info.nix`): it does so by generating a global `dir` file when `info` is launched.

This patch applies the same trick for the Emacs `info` command.

The problem with this patch is that it affects non-nixos nix installations too. I think this shouldn't be a problem, but someone may want to check (I only checked on nixos).

cc @chaoflow @lovek323 @peti @the-kenny

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8519
base-commit: 6a3b25dbd3e1f3a7257bc34e97d51254392484c2
