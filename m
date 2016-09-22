From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: binutils conflicts with itself (due to .dev output)
Date: Thu, 22 Sep 2016 10:34:14 +0000
Message-ID: <18839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/18839
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

So it cannot be installed:

```
$ nix-env -iA nixos.binutils
installing ‘binutils-2.27’
building path(s) ‘/nix/store/g6iksgvyza9470w1rsvk2mhxkk747cp0-user-environment’
Wide character in die at /nix/store/64jc9gd2rkbgdb4yjx3nrgc91bpjj5ky-buildenv.pl line 79.
collision between ‘/nix/store/xank34knz9h7351m1km1x4bz4p8l1x46-binutils-2.27/bin/addr2line’ and ‘/nix/store/nqdk6dzwwhrq63gmiy4hm473z51yxcan-binutils-2.27-dev/bin/addr2line’; use ‘nix-env --set-flag priority NUMBER PKGNAME’ to change the priority of one of the conflicting packages
builder for ‘/nix/store/idd9rbr78x1i0kipk5qvf6ylq85f5jlk-user-environment.drv’ failed with exit code 255
error: build of ‘/nix/store/idd9rbr78x1i0kipk5qvf6ylq85f5jlk-user-environment.drv’ failed
```
## Technical details
- System: NixOS 16.09

---
GitHub: https://github.com/NixOS/nixpkgs/issues/18839
