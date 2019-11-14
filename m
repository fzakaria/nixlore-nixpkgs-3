From: "treffynnon" <treffynnon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [luaPackages.luasystem] Darwin install fails due to unecessary tight coupling with glibc
Date: Thu, 14 Nov 2019 02:06:44 +0000
Message-ID: <73270.c553690322@nixpkgs.nixlore.dev>
In-Reply-To: <73270@nixpkgs.nixlore.dev>
References: <73270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/73270#issuecomment-553690322
X-GitHub-Login: treffynnon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I thought that this bit would be enough, sorry.

> Installing the Lua module/package of busted fails on OSX with a notice stating it cannot be installed on darwin architecture.

The exact error message issued is:

```
~/.nixpkgs on  more-system-defaults-more-lua [!?] via impure took 1m38s 
└─λ. nix-shell --show-trace
error: while evaluating the attribute 'buildInputs' of the derivation 'nix-setup' at /Users/simon/.nixpkgs/shell.nix:26:5:
while evaluating the attribute 'passAsFile' of the derivation 'lua-5.2.4-env' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/build-support/trivial-builders.nix:7:14:
while evaluating 'requiredLuaModules' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/top-level/lua-packages.nix:35:24, called from /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/development/interpreters/lua-5/wrapper.nix:13:14:
while evaluating 'unique' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/lib/lists.nix:643:12, called from /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/top-level/lua-packages.nix:37:6:
while evaluating 'requiredLuaModules' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/top-level/lua-packages.nix:35:24, called from /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/top-level/lua-packages.nix:45:30:
while evaluating 'unique' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/lib/lists.nix:643:12, called from /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/top-level/lua-packages.nix:37:6:
while evaluating 'unique' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/lib/lists.nix:643:12, called from /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/lib/lists.nix:649:17:
while evaluating anonymous function at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/lib/lists.nix:152:16, called from undefined position:
while evaluating the attribute '__impureHostDeps' of the derivation 'lua5.2-luasystem-0.2.1-0' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/development/interpreters/lua-5/build-lua-package.nix:144:3:
while evaluating 'unique' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/lib/lists.nix:643:12, called from /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/stdenv/generic/make-derivation.nix:174:9:
while evaluating anonymous function at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/stdenv/generic/make-derivation.nix:174:36, called from /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/stdenv/generic/make-derivation.nix:174:21:
while evaluating 'chooseDevOutputs' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/lib/attrsets.nix:474:22, called from undefined position:
while evaluating 'unique' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/lib/lists.nix:643:12, called from /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/development/interpreters/lua-5/build-lua-package.nix:54:18:
while evaluating 'unique' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/lib/lists.nix:643:12, called from /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/lib/lists.nix:649:17:
while evaluating anonymous function at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/lib/lists.nix:152:16, called from undefined position:
while evaluating the attribute 'handled' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/stdenv/generic/check-meta.nix:251:7:
while evaluating 'handleEvalIssue' at /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/stdenv/generic/check-meta.nix:147:38, called from /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/stdenv/generic/check-meta.nix:252:14:
Package ‘glibc-2.27’ in /nix/store/afd08slyr6pwgqrf1r9jyd6nbqbvai2a-nix-master-25fb1e59d6/pkgs/development/libraries/glibc/default.nix:129 is not supported on ‘x86_64-darwin’, refusing to evaluate.

a) For `nixos-rebuild` you can set
  { nixpkgs.config.allowUnsupportedSystem = true; }
in configuration.nix to override this.

b) For `nix-env`, `nix-build`, `nix-shell` or any other Nix command you can add
  { allowUnsupportedSystem = true; }
to ~/.config/nixpkgs/config.nix.
```

The minimal nix-shell derivation that triggers this is:

```nix
let
  pkgs = import (
    builtins.fetchTarball {
      name = "nix-master-25fb1e59d6";
      url = https://github.com/NixOS/nixpkgs/archive/25fb1e59d61b735f2e7c759c37feb449ce7eb8ae.tar.gz;
      sha256 = "0bxb2qlp9cf1g78pa2mqllp7d0s0n8ypr7m39q3rl76adlmkr8qa";
    }
  ) {};
in
  with pkgs;
  stdenv.mkDerivation {
    name = "nix-setup";
    buildInputs = [
      bashInteractive
      (lua.withPackages(ps: with ps; [ luasystem ]))
    ];
  }
```
