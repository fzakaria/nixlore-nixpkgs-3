From: "averelld" <averelld@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tmux module: environment-variable setup problem
Date: Wed, 10 Apr 2019 19:43:51 +0000
Message-ID: <59277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/59277
X-GitHub-Login: averelld
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
TMUX_TMPDIR is no longer correctly set up for me via this line:
https://github.com/NixOS/nixpkgs/blob/master/nixos/modules/programs/tmux.nix#L180

It appears the fallback branch is taken due to some semi-recent change (any info on this appreciated).
The fallback looks wrong however, the set-environment is generated like
`export TMUX_TMPDIR="${XDG_RUNTIME_DIR:-"/run/user/\$(id -u)"}"` which results in 
`/run/user/$(id -u)` actually being set (that is, not interpolating because of the \\).

### Steps to reproduce
unset / don't have `XDG_RUNTIME_DIR` set, and try to use tmux.

## Technical details
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.34, NixOS, 19.09.git.de88a59 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre174426.acbdaa569f4"`
 - channels(averell): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/59277
