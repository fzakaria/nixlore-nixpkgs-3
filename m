From: "Moredread" <Moredread@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Missing man pages for passExtensions packages?
Date: Mon, 04 Mar 2019 21:31:05 +0000
Message-ID: <56850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56850
X-GitHub-Login: Moredread
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've added `pass-import`  and other extensions to `pass` by following the example of `pass-otp` in the `aliases.nix` file

https://github.com/NixOS/nixpkgs/blob/9bc5c624e5b6ccf0d7b5acb5b6e75be3ea9115d1/pkgs/top-level/aliases.nix#L222

by adding 

```
pass-custom = pkgs.pass.withExtensions (ext: [ext.pass-audit ext.pass-genphrase ext.pass-update ext.pass-otp ext.pass-import]);
````

to an package overlay in my `home-manager` config.

I can call `pass import` just fine, but running `man pass-import` fails. The man page is referenced at the end of `pass import -h` :

```
(...)
More information may be found in the pass-import(1) man page.
```

The same is likely through for other `passExtensions`, but I haven't checked them.

### Steps to reproduce

- Add `pass-custom = pkgs.pass.withExtensions (ext: [ext.pass-audit ext.pass-genphrase ext.pass-update ext.pass-otp ext.pass-import]);` to an overlay.
- Install `pass-custom`
- Run `pass import -h`
- Run `man pass-import`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.20.12, NixOS, 19.03.170684.07e2b59812d (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.03.170684.07e2b59812d, nixos-unstable-19.09pre171582.26d8a8c0eb2, nixpkgs-19.03.170684.07e2b59812d"`
 - nixpkgs: `/home/addy/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/56850
