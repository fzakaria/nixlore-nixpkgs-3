From: "YuMingLiao" <YuMingLiao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Does nixos have libicu-dev?
Date: Sun, 15 Jul 2018 04:40:06 +0000
Message-ID: <43555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43555
X-GitHub-Login: YuMingLiao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

I would like to run [haskellers](https://github.com/snoyberg/haskellers) to learn how to javascript in yesod.
It says it needs `libicu-dev` in its description.

So I tried install `apt` first. After installed, I can't use it.
`apt`
`E: Unable to determine a suitable packaging system type`

And I searched libicu-dev in [website](https://nixos.org/nixos/packages.html#) and there is no libicu-dev in nixos.
So I installed icu4c
`nix-env -iA nixos.icu4c`

`nix-env -q`
there is `icu4c-59.1`

```
But I still get error message when I `stack exec -- yesod devel`:
    Process exited with code: ExitFailure 1
    Logs have been written to: /root/haskell/test/haskeller/haskellers/.stack-work/logs/text-icu-0.7.0.1.log

    Configuring text-icu-0.7.0.1...
    Cabal-simple_mPHDZzAJ_2.0.1.0_ghc-8.2.2: Missing dependencies on foreign
    libraries:
    * Missing C libraries: icuuc, icui18n, icudata
    This problem can usually be solved by installing the system packages that
    provide these libraries (you may need the "-dev" versions). If the libraries
    are already installed but in a non-standard location then you can use the
    flags --extra-include-dirs= and --extra-lib-dirs= to specify where they are.
Type help for available commands. Press enter to force a rebuild.
```


### Steps to reproduce
`git clone https://github.com/snoyberg/haskellers.git`
`stack install yesod-bin cabal-install --install-ghc && stack build`
(and I haven't successfully follow the postgres part. So I just skip it.)
`nix-env -iA nixos.icu4c`
`stack exec -- yesod devel`
and get error message above.


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.09pre139319.1d9330d63a5 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre139319.1d9330d63a5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---

Does nixos have libicu-dev?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/43555
