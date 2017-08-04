From: "pvmart" <pvmart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build gnustep-make on osx 10.12
Date: Fri, 04 Aug 2017 20:17:09 +0000
Message-ID: <27946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27946
X-GitHub-Login: pvmart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
```
configure flags: --prefix=/nix/store/id9ncgn105cp1icxwy4rbdl6jqilpy88-gnustep-make-2.6.8 --with-layout=fhs-system --disable-install-p --with-config-file=/nix/store/id9ncgn105cp1icxwy4rbdl6jqilpy88-gnustep-make-2.6.8/etc/GNUstep/GNUstep.conf
checking build system type... i386-apple-darwin16.7.0
checking host system type... i386-apple-darwin16.7.0
checking target system type... i386-apple-darwin16.7.0
checking for library combo... apple-apple-apple
checking for gcc... clang
checking whether the C compiler works... yes
checking for C compiler default output file name... a.out
checking for suffix of executables...
checking whether we are cross compiling... configure: error: in `/private/var/folders/db/8jrwbcyx73375g6d3pzzzlg40000z7/T/nix-build-gnustep-make-2.6.8.drv-1/gnustep-make-2.6.8':
configure: error: cannot run C compiled programs.
If you meant to cross compile, use `--host'.
See `config.log' for more details
builder for ‘/nix/store/37jilqd8jyn2sjj1wmnc5nhjz3ds5xcj-gnustep-make-2.6.8.drv’ failed with exit code 1
```
### Steps to reproduce
nix-env -f '<nixpkgs>' -i gnustep-make

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
ProductName:	Mac OS X
ProductVersion:	10.12.6
BuildVersion:	16G29
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.13
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.09pre-git"
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
n/a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27946
