From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: vim_configurable fails to start due to Ruby relocation error
Date: Sun, 27 May 2018 01:43:13 +0000
Message-ID: <41126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41126
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

```bash
$ vim
vim: relocation error: /nix/store/x932mdkafx2c4dzqznj7cwa6974lywr0-ruby-2.4.4/lib/libruby.so.2.4: symbol rb_obj_is_proc, version  not defined in file  with link time reference
```

### Steps to reproduce

```bash
$ nix-shell -p vim_configurable
$ vim
```



## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.38, NixOS, 18.03.132507.5f2da7f837e (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(vaibhavsagar): `"nixpkgs-18.03.131807.489a14add9a"`
 - channels(root): `"nixos-18.03.132507.5f2da7f837e"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41126
