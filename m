From: "goertzenator" <goertzenator@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: wrong XDG_RUNTIME_DIR inside tmux
Date: Mon, 09 Jul 2018 14:38:27 +0000
Message-ID: <43254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43254
X-GitHub-Login: goertzenator
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
`XDG_RUNTIME_DIR` is set wrong inside a tmux causing `systemctl --user` to fail.

### Steps to reproduce
Correct behavior before entering a tmux:
```
[goertzen@charon:~]$ echo $XDG_RUNTIME_DIR
/run/user/1000
```
Wrong behavior after entering tmux:
```
[goertzen@charon:~]$ tmux
[goertzen@charon:~]$ echo $XDG_RUNTIME_DIR
/run/user/0

[goertzen@charon:~]$ id -u
1000

[goertzen@charon:~]$ systemctl --user
Failed to connect to bus: Permission denied
```

FWIW, I have another NixOS machine on which this issue does not occur.


## Technical details

```
[goertzen@charon:~]$ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.32 MiB download, 1.90 MiB unpacked):
  /nix/store/5hszvi0hczzh25mmsz5rkb9qa758c10p-bash-4.4-p12-dev
  /nix/store/bkx6rzqciq0sdn1z5liard33ffvv1n3s-bash-4.4-p12-doc
copying path '/nix/store/bkx6rzqciq0sdn1z5liard33ffvv1n3s-bash-4.4-p12-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/5hszvi0hczzh25mmsz5rkb9qa758c10p-bash-4.4-p12-dev' from 'https://cache.nixos.org'...
/nix/store/l3nz0167a4xhb78ldcjns5p4dwvlm1cw-stdenv/setup: line 757: /run/user/0/env-vars: Permission denied
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.51, NixOS, 18.03.132768.94d80eb7247 (Impala)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.132768.94d80eb7247"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43254
