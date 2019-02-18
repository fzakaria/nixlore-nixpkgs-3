From: "thedavidmeister" <thedavidmeister@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ethereum parity is too old to sync
Date: Mon, 18 Feb 2019 04:01:16 +0000
Message-ID: <55984@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/55984
X-GitHub-Login: thedavidmeister
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

current stable version of parity is `2.2.10-stable`

https://github.com/paritytech/parity-ethereum/releases

current version in nix pkgs as `altcoins.parity` is `1.11.8`

this version is so old that running `parity --no-warp` dies around block `7079993` and cannot validate (at least i _hope_ that is why it cannot validate)

i see a lot of debug output, but this seems relevant as some Rust debug output:

```
2019-02-18 14:48:50  Stage 3 block verification failed for #7080000 (0x30f1…ebc9)
Error: Error(Block(InvalidDifficulty(Mismatch { expected: 2584251159642656, found: 2584526037287456 })), State { next_error: None, backtrace: InternalBacktrace { backtrace: None } })
2019-02-18 14:48:50  
Bad block detected: Error(Block(InvalidDifficulty(Mismatch { expected: 2584251159642656, found: 2584526037287456 })), State { next_error: None, backtrace: InternalBacktrace { backtrace: None } })
```

### Steps to reproduce

- `nix-shell -p parity --run 'parity --no-warp'`
- wait...
- see the error validating blocks ~7079993

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

```
[thedavidmeister@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.7, NixOS, 19.03pre161883.e85c1f58680 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre165037.eebd1a92637, nixpkgs-19.03pre160749.3a393eecafb"`
 - channels(thedavidmeister): `"nixos-19.03pre169108.36f31600749"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/55984
