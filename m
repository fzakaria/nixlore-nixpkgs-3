From: "lexleogryfon" <lexleogryfon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: FISH segfault inside buildFHSUserEnv
Date: Tue, 06 Feb 2018 10:00:42 +0000
Message-ID: <34656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34656
X-GitHub-Login: lexleogryfon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Friendly Interactive SHell segfault when involved inside pkgs.buildFHSUserEnv

### Steps to reproduce

nix-shell yourFHS.nix

contents of yourFHS.nix
```
{ pkgs ? import <nixpkgs> {} }: # 

(pkgs.buildFHSUserEnv {
  


  name = "example-env";
  targetPkgs = pkgs: with pkgs; [
    coreutils fish
  ];


  runScript = "fish";
}).env

```
execute
```
fish --debug-level {2,3,4,5}

output:
<3> fish: Skipping fork: no output for internal builtin 'test'
<3> fish: Set status of test -f /etc/fish/config.fish to 0 using short circuit
<3> fish: Job is constructed
Segmentation fault

```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.78, NixOS, 17.09.2875.c2b668ee726 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2875.c2b668ee726"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/34656
