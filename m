From: "manpages" <manpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [HaskellNG] Missing glib >=0.13.0.0 && <0.14
Date: Tue, 20 Jan 2015 08:56:54 +0000
Message-ID: <5863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/5863
X-GitHub-Login: manpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While trying to build [gio](http://hackage.haskell.org/package/gio-0.13.0.4), I get "Missing glib >=0.13.0.0 && <0.14". I use the following system:
### haskellEnvDemo definition
```
    haskellEnvDemo = pkgs.haskellngPackages.ghcWithPackages (p: with p; [
      gio
    ]);
```
### bleeding definition
```
NIX_PATH=$NIX_PATH:bleeding=/root/nixpkgs
```
```
alias bleeding='nix-env -f "<bleeding>"'
```
```
[root@brainstorm:~/nixpkgs]# git log | head -n 1
commit 02e7a4d403798f3bdfe92283066f227732f886c8
```
### missing glib >=0.13.0.0 && <0.14
```
λ bleeding -iA haskellEnvDemo
replacing old ‘ghc-7.8.4’
installing ‘ghc-7.8.4’
download-from-binary-cache.pl: binary cache ‘http://hydra.cryp.to’ is not trusted (please add it to ‘trusted-binary-caches’ in /etc/nix/nix.conf)
these derivations will be built:
  /nix/store/f3rcx1x3nn2sa5pc4mbllifi4znk27hf-haskell-gio-0.13.0.4.drv
  /nix/store/pn0s67xzydv7z0k2s3vx1kfxj06slww6-ghc-7.8.4.drv
building path(s) ‘/nix/store/25mx4pgpvpcsn7qhldsllbypy180q48r-haskell-gio-0.13.0.4’
building /nix/store/25mx4pgpvpcsn7qhldsllbypy180q48r-haskell-gio-0.13.0.4
setupCompilerEnvironmentPhase
Building with /nix/store/cq4qqjii3s9ghr6p59kkrdf44wnyhpp4-ghc-7.8.4.
unpacking sources
unpacking source archive /nix/store/rm6jrh3nhdra3z9i2anc3frqiiq7kn2k-gio-0.13.0.4.tar.gz
source root is gio-0.13.0.4
patching sources
jailbreakPhase
compileBuildDriverPhase
setupCompileFlags: -package-db=/tmp/nix-build-haskell-gio-0.13.0.4.drv-0/package.conf.d -j1
[1 of 2] Compiling SetupWrapper     ( SetupWrapper.hs, /tmp/nix-build-haskell-gio-0.13.0.4.drv-0/SetupWrapper.o )
[2 of 2] Compiling Main             ( Setup.hs, /tmp/nix-build-haskell-gio-0.13.0.4.drv-0/Main.o )
Linking Setup ...
configuring
configureFlags: --verbose --prefix=/nix/store/25mx4pgpvpcsn7qhldsllbypy180q48r-haskell-gio-0.13.0.4 --libdir=$prefix/lib/$compiler --libsubdir=$pkgid --with-gcc=cc --package-db=/tmp/nix-build-haskell-gio-0.13.0.4.drv-0/package.conf.d --ghc-option=-optl=-Wl,-rpath=/nix/store/25mx4pgpvpcsn7qhldsllbypy180q48r-haskell-gio-0.13.0.4/lib/ghc-7.8.4/gio-0.13.0.4 --enable-split-objs --disable-library-profiling --enable-shared --enable-library-vanilla --enable-executable-dynamic --enable-tests --extra-include-dirs=/nix/store/5b38bh8arsmn8dxyk0cxl8fy73wyq6sb-glib-2.42.1/include --extra-lib-dirs=/nix/store/5b38bh8arsmn8dxyk0cxl8fy73wyq6sb-glib-2.42.1/lib --extra-include-dirs=/nix/store/1wckfzjh15azhw5bxrbrsbzrjklmsr82-pcre-8.36/include --extra-lib-dirs=/nix/store/1wckfzjh15azhw5bxrbrsbzrjklmsr82-pcre-8.36/lib --extra-include-dirs=/nix/store/a2p5i9hb5hpqssh7vp402r6n9slfayqx-zlib-1.2.8/include --extra-lib-dirs=/nix/store/a2p5i9hb5hpqssh7vp402r6n9slfayqx-zlib-1.2.8/lib --extra-include-dirs=/nix/store/ryh3xlyylb59awppkpd1q9kzbpb8d870-libffi-3.0.13/include --extra-lib-dirs=/nix/store/ryh3xlyylb59awppkpd1q9kzbpb8d870-libffi-3.0.13/lib --extra-lib-dirs=/nix/store/ryh3xlyylb59awppkpd1q9kzbpb8d870-libffi-3.0.13/lib64
[1 of 2] Compiling Gtk2HsSetup      ( Gtk2HsSetup.hs, dist/setup-wrapper/Gtk2HsSetup.o )
[2 of 2] Compiling Main             ( SetupMain.hs, dist/setup-wrapper/Main.o )
Linking dist/setup-wrapper/setup ...
Configuring gio-0.13.0.4...
setup: At least the following dependencies are missing:
glib >=0.13.0.0 && <0.14
builder for ‘/nix/store/f3rcx1x3nn2sa5pc4mbllifi4znk27hf-haskell-gio-0.13.0.4.drv’ failed with exit code 1
cannot build derivation ‘/nix/store/pn0s67xzydv7z0k2s3vx1kfxj06slww6-ghc-7.8.4.drv’: 1 dependencies couldn't be built
error: build of ‘/nix/store/pn0s67xzydv7z0k2s3vx1kfxj06slww6-ghc-7.8.4.drv’ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/5863
