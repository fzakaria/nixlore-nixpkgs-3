From: "coot" <coot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskellPackages.category fails to build
Date: Mon, 06 Aug 2018 18:34:06 +0000
Message-ID: <44565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44565
X-GitHub-Login: coot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

### Steps to reproduce
```
nix-env -f "<nixpkgs>" -i -A haskellPackages.category
```
## Technical details
```
installing 'category-0.2.0.1'
these derivations will be built:
  /nix/store/4a4zqrqrd46y2jxmv1398kg0v6ck2ivr-category-0.2.0.1.drv
these paths will be fetched (0.43 MiB download, 5.75 MiB unpacked):
  /nix/store/2j45dnw7kckf9v2a2ydpphpacsgbjk51-util-0.1.10.1-doc
  /nix/store/brvs38yjq4kk5xvswsaaxaw84q972zc9-alg-0.2.5.0
  /nix/store/ca4b7d8xacm89qhk7lq2hk2v0gnbwahn-alg-0.2.5.0-doc
  /nix/store/iwsy5701w9pw0m73yagcx33k3vzw5d2j-util-0.1.10.1
copying path '/nix/store/2j45dnw7kckf9v2a2ydpphpacsgbjk51-util-0.1.10.1-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/ca4b7d8xacm89qhk7lq2hk2v0gnbwahn-alg-0.2.5.0-doc' from 'https://cache.nixos.org'...
copying path '/nix/store/iwsy5701w9pw0m73yagcx33k3vzw5d2j-util-0.1.10.1' from 'https://cache.nixos.org'...
copying path '/nix/store/brvs38yjq4kk5xvswsaaxaw84q972zc9-alg-0.2.5.0' from 'https://cache.nixos.org'...
building '/nix/store/4a4zqrqrd46y2jxmv1398kg0v6ck2ivr-category-0.2.0.1.drv'...
setupCompilerEnvironmentPhase
Build with /nix/store/789g7kamx0dv1lnrkds24i73pbqzvfzy-ghc-8.4.3.
ignoring (possibly broken) abi-depends field for packages
ignoring (possibly broken) abi-depends field for packages
unpacking sources
unpacking source archive /nix/store/zv99510ym5wvmkiw2j5wjrd5pv8f5z3l-category-0.2.0.1.tar.gz
source root is category-0.2.0.1
setting SOURCE_DATE_EPOCH to timestamp 1515185256 of file category-0.2.0.1/Setup.hs
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-category-0.2.0.1.drv-2/setup-package.conf.d -j8 -threaded
[1 of 2] Compiling Prelude          ( Prelude.hs, /tmp/nix-build-category-0.2.0.1.drv-2/Prelude.o )

Prelude.hs:5:1: error:
    Could not find module ‘Algebra
    Use -v to see a list of the files searched for.
  |
5 | import Algebra (Group)
  | ^^^^^^^^^^^^^^^^^^^^^^
builder for '/nix/store/4a4zqrqrd46y2jxmv1398kg0v6ck2ivr-category-0.2.0.1.drv' failed with exit code 1
error: build of '/nix/store/4a4zqrqrd46y2jxmv1398kg0v6ck2ivr-category-0.2.0.1.drv' failed  
```
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.
 - system: `"x86_64-linux"`
 - host os: `Linux 4.16.5-gentoo-nvidia, Gentoo, noversion`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixpkgs"`
 - channels(marcin): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44565
