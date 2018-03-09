From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux module broken
Date: Fri, 09 Mar 2018 13:44:29 +0000
Message-ID: <36648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36648
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The `secureSocket` option, enabled by default, results in `TMUX_TMPDIR` being set to `/run/user/$(id -u)` — literally, with the command substitution not taking place. This prevents tmux from running, as `/run/user/$(id -u)` does not exist and the user does not have permission to create it.

### Steps to reproduce
Set `programs.tmux.enable = true;` in a plain nixos config. Log in as a regular user and try running tmux.


The tmux module doesn't really do anything a wrapper can't accomplish, so I personally think it should be removed and replaced with some wrapper generator that can be used on non-NixOS systems as well. Thoughts and feedback on this solution welcome! Do we have a general policy on this sort of thing?

Advantages of nixos module:
 - Type checking and auto-generated documentation

Advantages of wrapper generator:
 - OS-agnostic
 - Works on a per-user basis and for unprivileged users
 - Works with nix-shell

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 17.09.3129.1dcd022f01b (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0pre5889_c287d731`
 - channels(root): `"nixos-17.09.3129.1dcd022f01b"`
 - channels(linus): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36648
