From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Locales broken on FHSUserEnv
Date: Mon, 25 Feb 2019 14:10:55 +0000
Message-ID: <56347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56347
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Recently, my FHS user env broke. I've been using it for a few years every day without problems but now some recent change in nixos-unstable broke it.

### Steps to reproduce

Here's a minimal example:

I launch the FHS user env:
```
$ nix-shell locales-test.nix 
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
```
Inside the FHS user env, I can try to set locales and get the same error:
```
$ export LC_ALL="en_US.UTF-8"
bash: warning: setlocale: LC_ALL: cannot change locale (en_US.UTF-8)
```
My minimal FHS user env definition file `locales-test.nix` for reproduction looks like:
```
{ pkgs ? import <nixpkgs> {} }:

(
  pkgs.buildFHSUserEnv {
    name = "test";
    targetPkgs = pkgs: (
      with pkgs; [
        bash
        glibcLocales
      ]
    );
  }
).env
```
For comparison, this works fine:
```
$ nix-shell --pure -p bash glibcLocales
[nix-shell:~]$ export LC_ALL="en_US.UTF-8"
```
## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.102, NixOS, 19.03.git.19eedaf (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56347
