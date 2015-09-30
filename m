From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] picolisp, ccl and sbcl improvements
Date: Wed, 30 Sep 2015 19:32:41 +0000
Message-ID: <10104.c144515721@nixpkgs.nixlore.dev>
In-Reply-To: <10104@nixpkgs.nixlore.dev>
References: <10104@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10104#issuecomment-144515721
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cannot merge as is, it breaks the tarball job:

```
$ nix-build pkgs/top-level/release.nix -A tarball
...
checking pkgs/top-level/all-packages.nix on x86_64-linux
checking pkgs/top-level/all-packages.nix on x86_64-darwin
error: while querying the derivation named ‘ccl-1.10’:
while evaluating the attribute ‘src’ of the derivation ‘ccl-1.10’ at /tmp/nix-build-nixpkgs-tarball-16.03pre1234.abcdef.drv-0/nixpkgs/pkgs/development/compilers/ccl/default.nix:28:3:
while evaluating the derivation attribute ‘name’ at /tmp/nix-build-nixpkgs-tarball-16.03pre1234.abcdef.drv-0/nixpkgs/pkgs/build-support/fetchsvn/default.nix:26:3:
while evaluating anonymous function at /tmp/nix-build-nixpkgs-tarball-16.03pre1234.abcdef.drv-0/nixpkgs/lib/lists.nix:170:7, called from /tmp/nix-build-nixpkgs-tarball-16.03pre1234.abcdef.drv-0/nixpkgs/pkgs/build-support/fetchsvn/default.nix:10:15:
while evaluating ‘splitString’ at /tmp/nix-build-nixpkgs-tarball-16.03pre1234.abcdef.drv-0/nixpkgs/lib/strings.nix:133:23, called from /tmp/nix-build-nixpkgs-tarball-16.03pre1234.abcdef.drv-0/nixpkgs/pkgs/build-support/fetchsvn/default.nix:10:28:
while evaluating ‘recurse’ at /tmp/nix-build-nixpkgs-tarball-16.03pre1234.abcdef.drv-0/nixpkgs/lib/strings.nix:143:24, called from /tmp/nix-build-nixpkgs-tarball-16.03pre1234.abcdef.drv-0/nixpkgs/lib/strings.nix:154:7:
while evaluating ‘addContextFrom’ at /tmp/nix-build-nixpkgs-tarball-16.03pre1234.abcdef.drv-0/nixpkgs/lib/strings.nix:127:23, called from /tmp/nix-build-nixpkgs-tarball-16.03pre1234.abcdef.drv-0/nixpkgs/lib/strings.nix:136:11:
attribute ‘x86_64-darwin’ missing, at /tmp/nix-build-nixpkgs-tarball-16.03pre1234.abcdef.drv-0/nixpkgs/pkgs/development/compilers/ccl/default.nix:25:9
build time elapsed:  0m0.038s 0m0.021s 1m22.683s 0m3.955s
builder for ‘/nix/store/msdc5nzdhfzbzwr3n2a4v4s7m1gms1rj-nixpkgs-tarball-16.03pre1234.abcdef.drv’ failed with exit code 1
error: build of ‘/nix/store/msdc5nzdhfzbzwr3n2a4v4s7m1gms1rj-nixpkgs-tarball-16.03pre1234.abcdef.drv’ failed
```
