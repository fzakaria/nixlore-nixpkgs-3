From: "solomon-b" <solomon-b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build VTE on MacOS
Date: Tue, 19 May 2020 17:23:24 +0000
Message-ID: <88179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88179
X-GitHub-Login: solomon-b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to build VTE on `MacOS 10.15.3` and am getting an error that `cc` doesn't support some flags:
```
Compiler for C supports link arguments -Wl,-Bsymbolic-functions: NO

meson.build:361:2: ERROR: Assert failed: -Wl,-Bsymbolic-functions is required but not supported

A full log can be found at /private/tmp/nix-build-vte-0.58.2.drv-0/vte-0.58.2/build/meson-logs/meson-log.txt
builder for '/nix/store/7zdhyyqw2hcvd474z4l3icpk3g78gv7m-vte-0.58.2.drv' failed with exit code 1
error: build of '/nix/store/7zdhyyqw2hcvd474z4l3icpk3g78gv7m-vte-0.58.2.drv' failed
~ on ☁️  us-west-1 took 1m23s
➜ which cc
/usr/bin/cc
~ on ☁️  us-west-1
➜ cc --version
Apple clang version 11.0.0 (clang-1100.0.33.17)
Target: x86_64-apple-darwin19.3.0
Thread model: posix
InstalledDir: /Applications/Xcode.app/Contents/Developer/Toolchains/XcodeDefault.xctoolchain/usr/bin
```
**To Reproduce**
Steps to reproduce the behavior:
1. `nix-shell -p vte`

**Expected behavior**
I would expect the build to succeed.

**Screenshots**
If applicable, add screenshots to help explain your problem.

**Additional context**
```
➜ sudo -i nix-channel --list
Password:
nixpkgs https://nixos.org/channels/nixpkgs-20.03-darwin
```
**Notify maintainers**

@hedning @worldofpeace

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
➜ nix-shell -p nix-info --run "nix-info -m"
these paths will be fetched (0.01 MiB download, 0.03 MiB unpacked):
  /nix/store/15s0r6ihh4mll9q6wy55m0dvp0mycsix-nix-info
  /nix/store/mpmi7x3hqpxdbjv5ky5bx46gm622dz81-DarwinTools-1
copying path '/nix/store/mpmi7x3hqpxdbjv5ky5bx46gm622dz81-DarwinTools-1' from 'https://cache.nixos.org'...
copying path '/nix/store/15s0r6ihh4mll9q6wy55m0dvp0mycsix-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-darwin"`
 - host os: `Darwin 19.3.0, macOS 10.15.3`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.3.4`
 - channels(root): `"nixpkgs-20.03pre214811.82b5f87fcc7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: `vte`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/88179
