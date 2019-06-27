From: "codedmart" <codedmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mopidy-gmusic: failed with exit code 25
Date: Thu, 27 Jun 2019 15:56:03 +0000
Message-ID: <63861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63861
X-GitHub-Login: codedmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Can't install mopidy-gmusic seeing a collision message and fails with exit code 25
```
collision between `/nix/store/aksq045jzpi0yyxhlcmya3myzki28rsd-python2.7-backports.ssl_match_hostname-3.7.0.1/lib/python2.7/site-packages/backports/__init__.pyc' and 
builder for '/nix/store/byfhf2k3l2z9c8ql147kppmz2f78kfs5-mopidy-with-extensions-2.2.2.drv' failed with exit code 25
```


### Steps to reproduce
`/etc/nixos/configuration.nix`
```
services.mopidy = {
  enable = true;
  extensionPackages = [ pkgs.mopidy-gmusic ];
};
```


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.55, NixOS, 19.03.173000.1c6bdbc766e (Koi)`
 - multi-user?: `no`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.03.173000.1c6bdbc766e"`
 - channels(codedmart): `"home-manager-19.03"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/63861
