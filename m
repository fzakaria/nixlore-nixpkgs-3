From: "mardukbp" <mardukbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: TeXmacs 1.99.7 build fails when running configure script
Date: Mon, 23 Jul 2018 22:59:58 +0000
Message-ID: <44035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44035
X-GitHub-Login: mardukbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

TeXmacs 1.99.2 is included in nixpkgs. However this version is very old. Therefore, I tried to build the latest version 1.99.7, but it fails when running the `configure` script.

### Steps to reproduce

I downloaded the [default.nix](https://github.com/NixOS/nixpkgs/blob/66b1712a6278d974a4ea7c6997fa70c19cc87701/pkgs/applications/editors/texmacs/default.nix) and [common.nix](https://github.com/NixOS/nixpkgs/blob/66b1712a6278d974a4ea7c6997fa70c19cc87701/pkgs/applications/editors/texmacs/common.nix) expressions, updated the version number to 1.99.7 and the SHA256 to 7dcb3a3c13d5290a1dd6684769d4ee54e54fd5bf93b2b1acd6bff404f75367a9 and tried to build with

`nix-build --option sandbox true -E 'with import <nixpkgs> {}; callPackage ./texmacs.nix {}'`

The build process failed with the following
```
checking for guile-config... guile-config
sh: =~: unknown operand
./configure: ./configure.lineno: line 7871: syntax error: bad substitution
builder for '/nix/store/x5n6r9wbnahmn2dmpa6smyxbpd3y1nav-TeXmacs-1.99.7.drv' failed with exit code 2
error: build of '/nix/store/x5n6r9wbnahmn2dmpa6smyxbpd3y1nav-TeXmacs-1.99.7.drv' failed
```
## Technical details

I did some research and this happens with shells that do not understand this operator. I added `bash` to the build dependencies of `texmacs`, but it did not solve the problem.

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
```
these paths will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/9g7kqxhdmd72dl1kqcmg80rx7h4xh9ki-nix-info
copying path '/nix/store/9g7kqxhdmd72dl1kqcmg80rx7h4xh9ki-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 4.4.0-130-generic, Ubuntu, 16.04.5 LTS (Xenial Xerus)`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(marduk): `"nixpkgs-18.09pre146471.d7d31fea7e7"`
 - nixpkgs: `/home/marduk/.nix-defexpr/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44035
