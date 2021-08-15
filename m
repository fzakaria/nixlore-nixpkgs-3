From: "jtacoma" <jtacoma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cross-compiling haskell executables for Android
Date: Sun, 15 Aug 2021 05:19:27 +0000
Message-ID: <56493.c898997400@nixpkgs.nixlore.dev>
In-Reply-To: <56493@nixpkgs.nixlore.dev>
References: <56493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/56493#issuecomment-898997400
X-GitHub-Login: jtacoma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just taking a peek at Haskell cross-compilation support on NixOS, I found this bug and repeated the steps to reproduce. The `nix-build [...]` command isn't working for me either right now, but I get a different error message:

```
$ git log  --oneline -n 1
4138cbd913f (HEAD -> nixos-unstable, origin/nixos-unstable) Merge pull request #133535 from ylh/patch-1
```

```
$ nix-build -A pkgsCross.aarch64-android-prebuilt.haskellPackages.hello
[...]
error: builder for '/nix/store/[...]-aarch64-unknown-linux-android-ghc-8.10.4.drv' failed with exit code 2;
[...]
> checking build system type... x86_64-pc-linux-gnu
> checking host system type... Invalid configuration `aarch64-android': system `android' not recognized
```

```
$ nix-shell -p nix-info --run "nix-info -m" 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.52, NixOS, 21.05.2478.a445f582988 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(jtacoma): `"nixpkgs-21.11pre300649.3e0ce8c5d47, home-manager, hydra, color, critical-false-brace"`
 - channels(root): `"nixos-21.05.2132.733682c3292, hydra"`
 - nixpkgs: `/home/jtacoma/.nix-defexpr/channels/nixpkgs`
```
