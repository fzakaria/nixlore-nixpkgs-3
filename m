From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixUnstable: error - disabled experimental feature
Date: Mon, 17 Feb 2020 06:48:52 +0000
Message-ID: <80332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80332
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Error work command 
```
nix edit -f ./default.nix mariadb
error: experimental Nix feature 'nix-command' is disabled
```
And hashes checksums incorrectly
```
nix build -f ./default.nix mariadb
hash mismatch in fixed-output derivation '/nix/store/g6a6y8ad45wjxcph32kbdlwqkjxach28-mariadb-10.3.20.tar.gz':
  wanted: sha256-QYGPLWhOBgFDtNgpPaRMfwnMZ21xlZQF+E5tyK/7xJI=
  got:    sha256-U4GPLWhOBgFDtNgpPaRMfwnMZ21xlZQF+E5tyK/7xJI=
cannot build derivation '/nix/store/6q15r7j59kapar7cyzmkjgmpnkvgmj2f-mariadb-server-10.3.20.drv': 1 dependencies couldn't be built
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/6q15r7j59kapar7cyzmkjgmpnkvgmj2f-mariadb-server-10.3.20.drv' failed
```

 - system: `"x86_64-linux"`
 - host os: `Linux 5.5.4-hardened, NixOS, 20.09.git.32bf68122c3 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre7250_94c93437`
 - channels(root): `"nixos-20.09pre213593.6d881472ef7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/80332
