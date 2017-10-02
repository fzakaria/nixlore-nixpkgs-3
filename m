From: "bhmiller" <bhmiller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nix-daemon.sh does not work in zsh
Date: Mon, 02 Oct 2017 14:03:48 +0000
Message-ID: <30021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/30021
X-GitHub-Login: bhmiller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

PATH is not getting updated correctly anymore post running `. /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh`, so unable to directly run `nix-shell` (running `/nix/var/nix/profiles/default/bin/nix-shell` works fine).

### Steps to reproduce

1. Run a fresh install of nix (`curl https://nixos.org/nix/install | sh`).
2. Try and get nix-shell to run from zsh
```
➜  ~ nix-shell
zsh: command not found: nix-shell
➜  ~ . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
➜  ~ nix-shell
zsh: command not found: nix-shell
```
3. Doing the same thing works from bash
```
➜  ~ bash
bash-3.2$ nix-shell
bash: nix-shell: command not found
bash-3.2$ . /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.sh
bash-3.2$ nix-shell

[nix-shell:~]$ 
```

Have not investigated yet if single user vs. multi user matters (http://zzamboni.org/post/using-nixs-single-user-mode-on-macos/).

## Technical details

* System: macOS High Sierra 10.13.1 Beta (17B25c)
* Nix version: 1.11.15
* Nixpkgs version: 18.03pre116432.263185aa68
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/30021
