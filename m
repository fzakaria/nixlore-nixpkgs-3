From: "lukateras" <lukateras@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: chrootenv: detect chrootenv-in-chrootenv scenario
Date: Mon, 18 Dec 2017 11:22:36 +0000
Message-ID: <32802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32802
X-GitHub-Login: lukateras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

chrootenv should detect chrootenv-in-chrootenv scenario and show a more useful error message than `unshare: Operation not permitted`. It took a lot of head-scratching to identify what's going on.

### Steps to reproduce

Run `chrootenv` inside `chrootenv`:

```
$ chrootenv=$(find /nix/store -name \*-chrootenv | head -1)
$ $chrootenv $chrootenv ls
/nix/store/d01wd24jkv781s2psvaccbw66zacxqyx-chrootenv:chrootenv.c:140: unshare: Operation not permitted
```

Thanks, @bkchr!

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.5, NixOS, 18.03.git.ab1d2a5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"overlay, nixos-18.03pre122666.afe9649210c"`
 - channels(chronos): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32802
