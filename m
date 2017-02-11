From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: installing unfree with nix-env -i <package> -f <somefile> does not display the unfree warning
Date: Sat, 11 Feb 2017 15:53:49 +0000
Message-ID: <22669@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22669
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Installing unfree packages as a user  without `{ allowUnfree = true; }`  in `~/.config/nixpkgs/config.nix` for `nix-env -i <package> -f <remote_source>` does not display the unfree warning.

Instead the installation fails with the more generic:
`error: selector <package> matches no derivations`

Using `nix-env -i <package>` works as usual and displays the unfree warning

### Steps to reproduce
1. set `{ allowUnfree = false; }` in `~/.config/nixpkgs/config.nix`
2. `nix-env -i idea-ultimate -f https://github.com/NixOS/nixpkgs-channels/archive/nixpkgs-unstable.tar.gz`

## Technical details

* System: 16.09.1650.d2cd8a0 (Flounder)
* Nix version: nix-env (Nix) 1.11.6
* Nixpkgs version: "16.09.1650.d2cd8a0"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22669
