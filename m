From: "hamishmack" <hamishmack@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Haskell: setupCompilerEnvironmentPhase doesn't recognize internal libraries
Date: Tue, 02 Jan 2018 02:39:51 +0000
Message-ID: <33149.c354695360@nixpkgs.nixlore.dev>
In-Reply-To: <33149@nixpkgs.nixlore.dev>
References: <33149@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/33149#issuecomment-354695360
X-GitHub-Login: hamishmack
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is working for me on nixos (perhaps it has been fixed for Linux), but I get a an error on macOS.   The macOS error seems to be related to [this macOS only code in setupCompilerEnvironmentPhase](https://github.com/NixOS/nixpkgs/blob/016aa581a757d468e35a03c6f8a3a0309af95e31/pkgs/development/haskell-modules/generic-builder.nix#L247).

**nixos**
```
[hamish@nixos:/home/hamish/nixpkgs]$ nix-build -A haskellPackages.haddock-api
/nix/store/gpwqi5268wgfqnc57jg7nny2p7ynypvp-haddock-api-2.18.1

[hamish@nixos:/home/hamish/nixpkgs]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.58, NixOS, 18.03pre118381.4068703502 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre122666.afe9649210c"`
 - channels(hamish): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
```

**macOS**
```
~/nixpkgs$ nix-build -A haskellPackages.haddock-api
these derivations will be built:
  /nix/store/96ml3gl7iq6ldr9zyr4xz2iqas71hwlg-haddock-api-2.18.1.drv
building path(s) ‘/nix/store/mnrmiz8fx02rb1mjrmwr0n6adv2dmkil-haddock-api-2.18.1-doc’, ‘/nix/store/nis2ncsl5qcvacyca4cdim5j605zrjas-haddock-api-2.18.1’, ‘/nix/store/ynn92mzcsy1r97klb5bwmm8rmd7x60zk-haddock-api-2.18.1-data’
setupCompilerEnvironmentPhase
Build with /nix/store/yszz79gj05f4dlgjbwbmglq8ydndnzr3-ghc-8.2.2.
ln: failed to create symbolic link '/nix/store/nis2ncsl5qcvacyca4cdim5j605zrjas-haddock-api-2.18.1/lib/links/libHShaddock-library-1.4.4-BXedb9tEAJEKpUW5xu3aRK-attoparsec-ghc8.2.2.dylib': File exists
ln: failed to create symbolic link '/nix/store/nis2ncsl5qcvacyca4cdim5j605zrjas-haddock-api-2.18.1/lib/links/libHShaddock-library-1.4.4-G8iPfxLjJ1KJncaQAcQooZ-ghc8.2.2.dylib': File exists
builder for ‘/nix/store/96ml3gl7iq6ldr9zyr4xz2iqas71hwlg-haddock-api-2.18.1.drv’ failed with exit code 1
error: build of ‘/nix/store/96ml3gl7iq6ldr9zyr4xz2iqas71hwlg-haddock-api-2.18.1.drv’ failed
/Users/hamish/.nix-profile/bin/ghc /Users/hamish/.nix-profile/bin/pkg-config
~/nixpkgs$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.3.0, macOS 10.13.2`
 - multi-user?: `no`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(hamish): `"nixpkgs-18.03pre122127.79081322ab9"`
 - channels(root): `"nixpkgs-18.03pre116939.d7d774deea"`
 - nixpkgs: `/Users/hamish/.nix-defexpr/channels/nixpkgs`
```
