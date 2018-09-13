From: "coretemp" <coretemp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: sqlitebrowser crashes when run nix-shell
Date: Thu, 13 Sep 2018 13:46:09 +0000
Message-ID: <46605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46605
X-GitHub-Login: coretemp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
nix-shell -p --pure sqlitebrowser --run sqlitebrowser
This application failed to start because it could not find or load the Qt platform plugin "xcb"
in "".

Reinstalling the application may fix this problem.
/tmp/nix-shell-16530-0/rc: line 1: 17015 Aborted                 sqlitebrowser
```

### Steps to reproduce
Full repro on my operating system: `nix-shell -p --pure sqlitebrowser --run sqlitebrowser`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.67, NixOS, 18.03.git.8b92a4e (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46605
