From: "Vskilet" <Vskilet@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Syncserver compilation failed
Date: Thu, 12 Apr 2018 08:22:03 +0000
Message-ID: <38830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38830
X-GitHub-Login: Vskilet
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
There is a problem when Nixos compile the serversyncstorage from mozilla. The problem is that syncserver use method .app of WSGIProxy2 but this method isn't available before 0.3

I will start to modified requirements.txt of mozservices and when it will be release, it would be great to change the version in : 
https://github.com/NixOS/nixpkgs/blob/7ebb82e04f17d96313f1d60c748f32a7f7bee9f6/pkgs/top-level/python-packages.nix#L10496

### Steps to reproduce
Enable syncserver in Nixos

You will have this output : 
https://hydra.nixos.org/build/72124841/log 

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03.131807.489a14add9a"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38830
