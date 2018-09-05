From: "yshui" <yshui@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot copy a file with mode 0444 in runInLinuxVM
Date: Wed, 05 Sep 2018 11:44:23 +0000
Message-ID: <46094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46094
X-GitHub-Login: yshui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When trying to copy a file, whose mode is 0444 (i.e. r--r--r--), `cp` fails with permission denied.

### Steps to reproduce
```
with import <nixpkgs> {};
pkgs.vmTools.runInLinuxVM (stdenv.mkDerivation rec {
  name = "asdf";
  kernel = pkgs.linux_4_14; # used as an example of 0444 file
  buildInputs = [ kernel ];
  buildCommand = "cp $kernel/bzImage $out/"; #fails
})
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.19_1, void, noversion`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.1`
 - channels(void): `"nixpkgs-18.09pre147700.03e47c388ac"`
 - nixpkgs: `/home/void/.nix-defexpr/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46094
