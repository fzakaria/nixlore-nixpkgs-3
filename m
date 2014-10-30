From: "MP2E" <MP2E@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Travis fails because of removed jfsrec
Date: Thu, 30 Oct 2014 00:08:52 +0000
Message-ID: <4725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4725
X-GitHub-Login: MP2E
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Travis has been giving build failures because of this:

```
error: getting status of `/home/travis/build/NixOS/nixpkgs/pkgs/tools/filesystems/jfsrec': No such file or directory
```

commit 06f8885609c136eb4ee1779635f0c58bca3ac5f3 seems to be at fault here..

The reason I didn't just fix this this bug and push upstream is because there are two different ways to approach this and I'm not sure which the best course of action is.
a) jfsrec removal was intentional, remove all references to jfsrec
b) restore jfsrec

Here is a listing of all current things pointing to jfsrec:

```
nixos/modules/profiles/base.nix:37:    #pkgs.jfsrec # disabled because of Boost dependency
nixos/modules/installer/cd-dvd/system-tarball-fuloong2f.nix:79:      pkgs.jfsrec
pkgs/top-level/all-packages.nix:1478:  jfsrec = callPackage ../tools/filesystems/jfsrec {
pkgs/top-level/release.nix:132:      jfsrec = linux;
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4725
