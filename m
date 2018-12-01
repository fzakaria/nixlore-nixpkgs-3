From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: netdata: Access to file is not permitted
Date: Sat, 01 Dec 2018 07:14:09 +0000
Message-ID: <51309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51309
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

After upgrade to 18.09 (from 18.03), netdata shows only this error in the browser:

>Access to file is not permitted: /nix/store/lj1ifxwl3cw8xg9l9a3cgmxip59im26a-netdata-1.11.0/share/netdata/web//index.html

The strange thing is that i can access it without problems on console:

```
[root@nas:~]# sudo -u netdata less /nix/store/lj1ifxwl3cw8xg9l9a3cgmxip59im26a-netdata-1.11.0/share/netdata/web//index.html

[root@nas:~]# echo $?
0
```

A similar patch was removed here and a test was added, that might not have detected this problem.

https://github.com/NixOS/nixpkgs/commit/0254ae4e80f9bf659430d2ec3e452ccb049ce2fb#diff-c080a3ec04b35f95254741800e1a3697

This test should also have failed:

```
curl -s http://localhost:19999/api/v1/data\?chart=users.pwrites | \
...
```

Response for http://nas.lan:19999/api/v1/data/?chart=users.pwrites on my system is:

`Chart is not found: users.pwrites` (HTTP Status Code 404)

I can reproduce this on 2 separate systems.

cc @lethalman

### Steps to reproduce

1. have netdata enabled
2. try to access it with browser

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.83, NixOS, 18.09.1446.db561c90ef3 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-18.09.1446.db561c90ef3, nixos-unstable-19.03pre159472.80738ed9dc0"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51309
