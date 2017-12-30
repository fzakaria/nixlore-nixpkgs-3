From: "tiramiseb" <tiramiseb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XDG_DATA_DIRS reinitalized to an incomplete value by zshenv
Date: Sat, 30 Dec 2017 23:38:56 +0000
Message-ID: <33219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33219
X-GitHub-Login: tiramiseb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using zsh as the default shell, the XDG_DATA_DIRS environment variable is reinitialized to `/run/opengl-driver/share:/etc/per-user-pkgs/sebastien/share:/home/sebastien/.nix-profile/share:/nix/var/nix/profiles/default/share:/run/current-system/sw/share`. Normally, it should contain paths to all packages providing a gschema file.

When using bash, this variable contains all those paths.

### Steps to reproduce

1. make sure Gnome is installed (`services.xserver.desktopManager.gnome3.enable = true` in `/etc/nixos/configuration.nix`)
2. open a terminal, default shell is Bash, execute `echo $XDG_DATA_DIRS` to check than there are many paths in this variable
3. add the following parameters to `/etc/nixos/configuration.nix` to install zsh as the default shell: `programs.zsh.enable = true; users.defaultUserShell = "/run/current-system/sw/bin/zsh";`
4. reboot
5. open a terminal, new default shell is Zsh, execute `echo $XDG_DATA_DIRS`: the variable does only contain the values mentioned above

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.72, NixOS, 17.09.git.7be4cb9 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2476.53e6d671a96"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Please note I'm using a clone of _nixpkgs_ with some local commits, that's why host os is tagged with "17.09.git.7be4cb9". However, I also tested this on a virtual machine which uses https://github.com/NixOS/nixpkgs. I'm 100% sure this issue is not caused by local commits.

### Source of the problem

I have tried to identify the source of the problem, here are the result of my search, however I do not have a fix to suggest.

Zsh sources `/etc/zshenv`, which sources `/nix/store/XXX-set-environment`, which redefines `XDG_DATA_DIRS`.
When I comment the `export XDG_DATA_DIRS=[...]` line in `/nix/store/XXX-set-environment` or when I comment `. /nix/store/XXX-set-environment` in `/etc/zshenv`, then this variable is not overriden (thus, it contains the whole list of needed paths).

I do not know if it is safe to not source `/nix/store/XXX-set-environment` in `/etc/zshenv`, I didn't take a look to other variables' values. I also do not know if it is safe to remove the `export XDG_DATA_DIRS=[...]` line from `/nix/store/XXX-set-environment`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/33219
