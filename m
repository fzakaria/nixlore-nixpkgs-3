From: "peterromfeldhk" <peterromfeldhk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: minio regression OSX
Date: Wed, 30 Jan 2019 08:42:47 +0000
Message-ID: <54919@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/54919
X-GitHub-Login: peterromfeldhk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
minio-2018-12-27T18-33-08Z stoped working on osx
```
go/src/github.com/minio/minio/vendor/github.com/rjeczalik/notify/watcher_fsevents_cgo.go:51: cannot use refZero (type *_Ctype_struct___CFAllocator) as type _Ctype_CFAllocatorRef in argument to func literal
```

(previous working version is minio-2018-07-31T02-11-47Z - `nix-shell -I nixpkgs=https://github.com/nixos/nixpkgs-channels/archive/4927a248b57efbebac03c1a21f904e281d0b95ed.tar.gz -p minio`)
### Steps to reproduce

```
nix-shell -I nixpkgs=https://github.com/nixos/nixpkgs-channels/archive/0abf1810668ec8df0321156b0675519610513100.tar.gz -p minio
```

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.7.0, macOS 10.13.6`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.2`
 - channels(peter): `""`
 - channels(root): `"nixpkgs-19.03pre167327.11cf7d6e1ff"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/54919
