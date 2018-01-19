From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-install --chroot option
Date: Fri, 19 Jan 2018 05:07:33 +0000
Message-ID: <34033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34033
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reposting from: https://github.com/NixOS/nixpkgs/commit/186c120bed6b5d4a9b1549159aa567005402000c#commitcomment-26939448

@copumpkin This --chroot option is a bit strange. It enabled me to rebuild my corrupted boot partition by basically setting up my OS while booted in via USB NixOS distro. However before I could I actually run nixos-rebuild, I needed to create /run/user/0. Perhaps this --chroot option should also do this as well. Otherwise it cannot create the temporary files/directories for running nixos-rebuild.

I also had to be careful with NIXOS_CONFIG setting (because the configuration.nix) may not be at the default position. And afterwards NIX_PATH when invoking the nixos-rebuild.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34033
