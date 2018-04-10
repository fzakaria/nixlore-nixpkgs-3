From: "mrkkrp" <mrkkrp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Is there a way to build Bootstrap on NixOS?
Date: Tue, 10 Apr 2018 13:53:16 +0000
Message-ID: <38683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38683
X-GitHub-Login: mrkkrp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description & Steps to reproduce

I tried to build bootstrap from sources following these instructions: https://getbootstrap.com/docs/4.1/getting-started/build-tools/. All went well until I executed

```
$ bundle install
```

At which point it encountered a dependency which requires `zlib`, namely `nokogiri` version 1.8.2. And that fails of course, because it can't find include files afaiu.

Is there a way to solve this?

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.29, NixOS, 18.09pre133640.ea145b68a01 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.09pre133640.ea145b68a01"`
 - channels(mark): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38683
