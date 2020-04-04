From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: quoted urls for RFC45, only the rebuilds
Date: Sat, 04 Apr 2020 17:36:21 +0000
Message-ID: <84130.rc403495496@nixpkgs.nixlore.dev>
In-Reply-To: <84130.patch.e20f308b8e53@nixpkgs.nixlore.dev>
References: <84130@nixpkgs.nixlore.dev> <84130.patch.e20f308b8e53@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84130#discussion_r403495496
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/haskell/ihaskell/wrapper.nix b/pkgs/development/tools/haskell/ihaskell/wrapper.nix
> @@ -9,7 +9,7 @@ let
>    ihaskellSh = writeScriptBin "ihaskell-notebook" ''
>      #! ${stdenv.shell}
>      export GHC_PACKAGE_PATH="$(echo ${ihaskellEnv}/lib/*/package.conf.d| tr ' ' ':'):$GHC_PACKAGE_PATH"
> -    export PATH="${stdenv.lib.makeBinPath ([ ihaskellEnv jupyter ])}\${PATH:+':'}$PATH"
> +    export PATH="${stdenv.lib.makeBinPath ([ ihaskellEnv jupyter ])}'' + "\${PATH:+':'}" + ''$PATH"

This doesn't actually work; it results in:

```console
$ NIXPKGS_ALLOW_BROKEN=1 nix-build -A ihaskell
...
/nix/store/bd3xj2p79zrqkz9xr8daq6752avvv90f-stdenv-linux/setup: eval: line 1275: unexpected EOF while looking for matching `"'
```

```suggestion
    export PATH="${stdenv.lib.makeBinPath ([ ihaskellEnv jupyter ])}''${PATH:+':'}$PATH"
```
You can simply use `''${foo}` as an escape, which results in the expected result:
```
#! /nix/store/z4ajipns0l1s8b2lrgpy6nng4cys7h99-bash-4.4-p23/bin/bash
export GHC_PACKAGE_PATH="$(echo /nix/store/h5n6xxgnxchzdxq47ppbq9j2q6nr35xf-ghc-8.8.3-with-packages/lib/*/package.conf.d| tr ' ' ':'):$GHC_PACKAGE_PATH"
export PATH="/nix/store/h5n6xxgnxchzdxq47ppbq9j2q6nr35xf-ghc-8.8.3-with-packages/bin:/nix/store/bpgh69gsklmmcsi0idknn1yihsz9lb45-python3-3.7.6-env/bin${PATH:+':'}$PATH"
/nix/store/h5n6xxgnxchzdxq47ppbq9j2q6nr35xf-ghc-8.8.3-with-packages/bin/ihaskell install -l $(/nix/store/h5n6xxgnxchzdxq47ppbq9j2q6nr35xf-ghc-8.8.3-with-packages/bin/ghc --print-libdir) && /nix/store/bpgh69gsklmmcsi0idknn1yihsz9lb45-python3-3.7.6-env/bin/jupyter notebook
```

See here for details on this syntax: https://nixos.org/nix/manual/#idm140737322106256
