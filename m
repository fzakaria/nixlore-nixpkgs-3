From: "nhooyr" <nhooyr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: packageOverrides in ~/.nixpkgs/config.nix overwrites /etc/nixos/configuration.nix
Date: Sun, 29 Jan 2017 12:50:22 +0000
Message-ID: <22259@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22259
X-GitHub-Login: nhooyr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
If I as a user, set a packageOverrides in my ~/.nixpkgs/config.nix, it will fully overwrite the packageOverrides in /etc/nixos/configuration.nix.

So say I overrode package go in /etc/nixos/configuration.nix. Then I overrode package neovim as a user in ~/.nixpkgs/config.nix. Now if I do `nix-env -i go` as the user, I will not get my overridden package from /etc/nixos/configuration.nix, I will get the regular package.

Is there any way to make it so the packageOverrides in ~/.nixpkgs/config.nix merges with the packageOverrides in /etc/nixos/configuration.nix?

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...) 17.03pre99759.f66d782 (Gorilla)
* Nix version: (run `nix-env --version`) nix-env (Nix) 1.11.6
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`) "17.03pre99759.f66d782"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22259
