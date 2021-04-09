From: "cmm" <cmm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cannot use ccache with clang on Linux
Date: Fri, 09 Apr 2021 07:42:26 +0000
Message-ID: <49894.c816485413@nixpkgs.nixlore.dev>
In-Reply-To: <49894@nixpkgs.nixlore.dev>
References: <49894@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49894#issuecomment-816485413
X-GitHub-Login: cmm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This still does not work -- I mean it does create an executable wrapper around clang & clang++, but it doesn't actually work.

- While creating the wrapper this is printed:
```
shrinking RPATHs of ELF executables and libraries in /nix/store/q4rni34yd21ss2pzzbypviwx849ihi1m-ccache-links-wrapper-
patching script interpreter paths in /nix/store/q4rni34yd21ss2pzzbypviwx849ihi1m-ccache-links-wrapper-
checking for references to /build/ in /nix/store/q4rni34yd21ss2pzzbypviwx849ihi1m-ccache-links-wrapper-...
substituteStream(): WARNING: pattern '
' doesn't match anything in file '/nix/store/q4rni34yd21ss2pzzbypviwx849ihi1m-ccache-links-wrapper-/nix-support/libc-ldflags'
substituteStream(): WARNING: pattern '
' doesn't match anything in file '/nix/store/q4rni34yd21ss2pzzbypviwx849ihi1m-ccache-links-wrapper-/nix-support/libcxx-ldflags'
```
- This is what I get for `clang --version`:
```
clang-11: error: no such file or directory: '2psxfb5z5wb7jy6m3pmfa-boost-1.75.0-dev/include'
clang-11: error: no input files
```
