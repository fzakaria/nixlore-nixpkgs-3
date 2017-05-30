From: "yuchangyuan" <yuchangyuan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ceph v10 support
Date: Tue, 30 May 2017 12:11:14 +0000
Message-ID: <26236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26236
X-GitHub-Login: yuchangyuan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Currently last version of ceph supported on NixOS is 9.x.x.

In order to make ceph v10.2.7 compile, I first duplicate all files from` <nixpkgs>/pkgs/tools/filesystems/ceph`, then modify [generic.nix](https://gist.github.com/yuchangyuan/6b55ccb175c0705879e27dbb610d484d) and [fix-pythonpath.patch](https://gist.github.com/yuchangyuan/94f80768dfc8cdac523bc4393c9c6bb3), also [make some change to the parameters](https://gist.github.com/yuchangyuan/c3b263609a1937f75477c6c3453af68c) that apply to generic.nix.

All above modification is is ad-hoc, and these changes actually make ceph v10 compiles on NixOS, but I wish there will be an official support for ceph v10 on NixOS.

## Technical details

* System: 17.03.982.b647a67dfe (Gorilla)
* Nix version: 1.11.8
* Nixpkgs version: 17.03.982.b647a67dfe
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26236
