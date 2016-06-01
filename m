From: "vrthra" <vrthra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: glibc-locales fails to compile and install on a prefixed nix installation.
Date: Wed, 01 Jun 2016 21:45:07 +0000
Message-ID: <15910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15910
X-GitHub-Login: vrthra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When using `glibc-locales` on a prefixed Nix installation, it fails to compile because it tries to write to a non-prefixed location.
### Steps to reproduce
```
bash-4.2$ cat ~/.nixpkgs/config.nix
pkgs:
{
  packageOverrides = self: {
    nixUnstable = self.nixUnstable.override {
       storeDir = "/scratch/gopinatr/nix/store";
       stateDir = "/scratch/gopinatr/nix/var"; };
  };
}
```
I have the latest master check out at $NIXPKGS. I am trying to install `glibc-locales`
```
bash-4.2$ nix-env -i glibc-locales -f $NIXPKGS 
installing ‘glibc-locales-2.23’
these derivations will be built:
  /scratch/gopinatr/nix/store/xw919hgaaqj1mbpfysng92ppnrfnp34p-glibc-locales-2.23.drv
building path(s) ‘/scratch/gopinatr/nix/store/j84kwchcycbsl8yr23g64z51zsdf3c3w-glibc-locales-2.23’
unpacking sources
unpacking source archive /scratch/gopinatr/nix/store/nn100a4p3dnwmmvfwyjv7msxyszfszj8-glibc-2.23.tar.gz
.....
make  -C localedata install-locales
make[2]: Entering directory '/tmp/nix-build-glibc-locales-2.23.drv-0/glibc-2.23/localedata'
.././scripts/mkinstalldirs /scratch/gopinatr/nix/store/j84kwchcycbsl8yr23g64z51zsdf3c3w-glibc-locales-2.23/lib/locale
mkdir -p -- /scratch/gopinatr/nix/store/j84kwchcycbsl8yr23g64z51zsdf3c3w-glibc-locales-2.23/lib/locale
aa_DJ.UTF-8...cannot create temporary file: /tmp/nix-build-glibc-locales-2.23.drv-0/scratch/gopinatr/nix/store/0wfgakp0ssbkr57jdaa23a55s9v6ldf2-glibc-2.23/lib/locale/locale-archive.F3I9sP: No such file or directory
Makefile:205: recipe for target 'install-aa_DJ.UTF-8/UTF-8' failed
make[2]: *** [install-aa_DJ.UTF-8/UTF-8] Error 1
make[2]: Leaving directory '/tmp/nix-build-glibc-locales-2.23.drv-0/glibc-2.23/localedata'
Makefile:421: recipe for target 'localedata/install-locales' failed
make[1]: *** [localedata/install-locales] Error 2
make[1]: Leaving directory '/tmp/nix-build-glibc-locales-2.23.drv-0/glibc-2.23'
Makefile:9: recipe for target 'localedata/install-locales' failed
make: *** [localedata/install-locales] Error 2

builder for ‘/scratch/gopinatr/nix/store/xw919hgaaqj1mbpfysng92ppnrfnp34p-glibc-locales-2.23.drv’ failed with exit code 2
error: build of ‘/scratch/gopinatr/nix/store/xw919hgaaqj1mbpfysng92ppnrfnp34p-glibc-locales-2.23.drv’ failed
```
That is, it seems to be trying to create `/tmp/nix-build-glibc-locales-2.23.drv-0/scratch/gopinatr/nix/store/0wfgakp0ssbkr57jdaa23a55s9v6ldf2-glibc-2.23/lib/locale/locale-archive.F3I9sP`, which should not happen because it is disregarding the Nix store directory.
## Technical details
- System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
```
bash-4.2$ cat /etc/redhat-release 
CentOS Linux release 7.2.1511 (Core) 
```
- Nix version: (run `nix-env --version`)
```
$ ~/.nix-profile/bin/nix-env --version
nix-env (Nix) 1.12pre4663_1b5b654
```
- Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
```
bash-4.2$ nix-instantiate -I nixpkgs=$NIXPKGS --eval '<nixpkgs>' -A lib.nixpkgsVersion 
"16.09pre-git"
```
This was found while trying to check sssd on a prefixed install #14697

---
GitHub: https://github.com/NixOS/nixpkgs/issues/15910
