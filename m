From: "karolchmist" <karolchmist@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Dotty in conflict with Scala
Date: Mon, 20 Nov 2017 11:17:41 +0000
Message-ID: <31858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/31858
X-GitHub-Login: karolchmist
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I've [added](https://github.com/NixOS/nixpkgs/pull/31478) a new package `dotty` to nixpkgs, which represents the new version of Scala 3.0. 

It works great when installed, but unfortunately causes a conflict with previous versions of Scala.

Is it acceptable, given that we try to install different versions of Scala compiler? 

If not, I would be happy to fix this problem but I don't know how to proceed... Can anyone give me some hints?

## Steps to reproduce

```
nix-env -i scala
nix-env -i dotty
```

Output :
```
installing ‘dotty-0.4.0-RC1’
building path(s) ‘/nix/store/7cd0ff9hva3fs9rgvhsz85bghp98hvkh-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 79.
collision between ‘/nix/store/vxzl4i68vgrfmdhrfcj61cs8b4iazfiq-dotty-0.4.0-RC1/lib/scala-xml_2.12-1.0.6.jar’ and ‘/nix/store/kyl3d46lgrqs9c2zk1q2j074d37l7rqv-scala-2.12.4/lib/scala-xml_2.12-1.0.6.jar’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/kjbgvv335b7n393iykzmgaj557xjwana-user-environment.drv’ failed with exit code 2
error: build of ‘/nix/store/kjbgvv335b7n393iykzmgaj557xjwana-user-environment.drv’ failed
```

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.61, NixOS, 18.03.git.35e52ff (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(karol): `""`
 - channels(root): `""`
 - nixpkgs: `/etc/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/31858
