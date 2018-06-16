From: "vaibhavsagar" <vaibhavsagar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `haskell.lib.justStaticExecutables` doesn't seem to reduce closure size
Date: Sat, 16 Jun 2018 11:03:33 +0000
Message-ID: <42095@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/42095
X-GitHub-Login: vaibhavsagar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskell.lib.justStaticExecutables` doesn't seem to reduce closure size as reported by `du -sch $(nix-store -qR $path)`. Is this the expected behaviour, and if so what is the way to remove unneeded dependencies to reduce closure size?

### Steps to reproduce
```bash
$ du -sch $(nix-store -qR $(nix-build -E "with import <nixpkgs> {}; pkgs.haskell.lib.justStaticExecutables pkgs.haskellPackages.pandoc"))
<...>
1.1G    /nix/store/hjvv3ayhyddz2piydw8rra85pczbsz9j-ghc-8.2.2
<...>
2.0G    total
```
## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.47, NixOS, 18.03.132645.43c77db3aa5 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(vaibhavsagar): `""`
 - channels(root): `"nixos-18.03.132645.43c77db3aa5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/42095
