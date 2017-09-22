From: "woffs" <woffs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos.haskellPackages.yaml yaml-0.8.23.3 broken on i686: "Setup: failed to parse output of 'ghc-pkg dump'"
Date: Fri, 22 Sep 2017 15:43:44 +0000
Message-ID: <29670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29670
X-GitHub-Login: woffs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Building haskellPackages.yaml for i686 fails. This breaks in turn building git-annex for me.

### Steps to reproduce
```
$ nix-build '<nixpkgs>' --argstr system i686-linux -A haskellPackages.yaml
these derivations will be built:
  /nix/store/sa0vp90smcnazhbsg3vwp92z366amcsw-yaml-0.8.23.3.drv
building path(s) ‘/nix/store/11d8lypdrh1dhgaq9d2az83r6aval548-yaml-0.8.23.3-doc’, ‘/nix/store/yff668yk8ywbbq9jsai3djvl5kzr9scr-yaml-0.8.23.3’
setupCompilerEnvironmentPhase
Build with /nix/store/5hkv6b51ijs95xhlrxnmvdx4sd0d1260-ghc-8.0.2.
unpacking sources
unpacking source archive /nix/store/bv3c4fnw8pd545amkirz9dfd5bv628cw-yaml-0.8.23.3.tar.gz
source root is yaml-0.8.23.3
/nix/store/j1ly0zzpnzb8y8ry6k4vi4prk8vwq233-set-source-date-epoch-to-latest.sh: line 7: warning: command substitution: ignored null byte in input
setting SOURCE_DATE_EPOCH to timestamp 1500016669 of file yaml-0.8.23.3/yaml.cabal
patching sources
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-yaml-0.8.23.3.drv-0/package.conf.d -j1 -threaded
[1 of 1] Compiling Main             ( Setup.lhs, /tmp/nix-build-yaml-0.8.23.3.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/yff668yk8ywbbq9jsai3djvl5kzr9scr-yaml-0.8.23.3 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --docdir=/nix/store/11d8lypdrh1dhgaq9d2az83r6aval548-yaml-0.8.23.3-doc/share/doc --with-gcc=gcc --package-db=/tmp/nix-build-yaml-0.8.23.3.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/yff668yk8ywbbq9jsai3djvl5kzr9scr-yaml-0.8.23.3/lib/ghc-8.0.2/yaml-0.8.23.3 --ghc-option=-j1 --disable-split-objs --disable-library-profiling --disable-profiling --enable-shared --disable-coverage --enable-library-vanilla --enable-executable-dynamic --enable-tests --ghc-option=-split-sections -f-system-libyaml --extra-include-dirs=/nix/store/1g4s6ky6kw81cf03s94241xrxbrnyqhf-libyaml-0.1.7/include --extra-lib-dirs=/nix/store/1g4s6ky6kw81cf03s94241xrxbrnyqhf-libyaml-0.1.7/lib
Configuring yaml-0.8.23.3...
Setup: failed to parse output of 'ghc-pkg dump'
builder for ‘/nix/store/sa0vp90smcnazhbsg3vwp92z366amcsw-yaml-0.8.23.3.drv’ failed with exit code 1
error: build of ‘/nix/store/sa0vp90smcnazhbsg3vwp92z366amcsw-yaml-0.8.23.3.drv’ failed

```
## Technical details

* System: NixOS: 18.03pre116054.a75265924f (Impala)
* Nix version: nix-env (Nix) 1.11.15
* Nixpkgs version: 18.03pre116054.a75265924f
* Sandboxing enabled: no

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29670
