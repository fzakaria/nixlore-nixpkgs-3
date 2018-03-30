From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: After upgrading to (preview) NixOS 18.03, nix-repl fails
Date: Fri, 30 Mar 2018 17:32:07 +0000
Message-ID: <38137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38137
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I upgrade to the current preview version of NixOS 18.03 and  `nix-repl` stopped working with the error:
> error: Nix database directory ‘/nix/var/nix/db’ is not writable: Permission denied

I've found a related issue #5713 about Zsh, so i tried:
```
export NIX_REMOTE=daemon
```
and indeed this fixed `nix-repl`.

I verified that the variable `NIX_REMOTE` is not defined in my user environment if i boot into `18.03pre`, but it is defined if i boot into `17.09`. (Currently i know nothing about what it does and how.)

I am using Bash.

### Steps to reproduce

In Bash:
```bash
nix-repl
echo $NIX_REMOTE
export NIX_REMOTE=daemon
nix-repl
```

## Technical details

```
§ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.03pre131587.b6ddb9913f2 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(alexey): `"nixos-17.03-17.03.1949.78e9665b48f, nixos-17.09-17.09.3205.12512f25e9e"`
 - channels(root): `"nixos-18.03pre131587.b6ddb9913f2"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38137
