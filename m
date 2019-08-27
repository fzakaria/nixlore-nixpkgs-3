From: "eljojo" <eljojo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Hash mismatch when deriving Pango
Date: Tue, 27 Aug 2019 00:44:49 +0000
Message-ID: <67537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/67537
X-GitHub-Login: eljojo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
I'm trying to build Nixos using a raspberry-pi-like system. It seems that there's a mismatch on pango which is preventing my build from succeeding. I am using unstable.

**To Reproduce**
Steps to reproduce the behavior:
1. nixos-rebuild switch --upgrade --fast (and some binary-caches options)

**Expected behavior**
build succeeds

**Screenshots**
```
  /nix/store/w7acf6gcql212a3135367cmqgx57yzfw-append-initrd-secrets.drv
  /nix/store/ycf4jxa8mx9xdi9ryf158j787z4qld4h-security-wrapper.drv
  /nix/store/nsvn04wvy484g87fyzcbkgdm9067m6l5-nixos-system-nixos-19.09pre190687.3f4144c30a6.drv
building '/nix/store/3p58ghcwr6xm64bqh3c761q3icnjhg0x-users-groups.json.drv'...
building '/nix/store/5dnrqbqfxv42y71cg2gmmwgqikwj4cb6-546f4c242d6f4fe312de3b7c918a848e5172e18d.patch.drv'...

trying https://gitlab.gnome.org/GNOME/pango/commit/546f4c242d6f4fe312de3b7c918a848e5172e18d.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   727  100   727    0     0   1197      0 --:--:-- --:--:-- --:--:--  1199
hash mismatch in fixed-output derivation '/nix/store/xgz8500svqqbafw4i0g9hdhsidxj6xxf-546f4c242d6f4fe312de3b7c918a848e5172e18d.patch':
  wanted: sha256:034na38cq98vk8gggn3yfr65jmv3jgig8d25zg89wydrandp14yr
  got:    sha256:1819sa84m0dvzbn9fa3z8jc4ypv0yyx006pwsyv0skxk2437w9fc
building '/nix/store/4crcxh8wsy8nk2hysar34khp9ip4l698-7d58e303159b2fb343af9a1ec4512238efa147c7.patch.drv'...
cannot build derivation '/nix/store/sp1skqnnifl3hs4nszzhzc0n311yjb76-pango-1.43.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/75ac89g7mnbd0652gd6njj7qpllrrjjh-gtk+-2.24.32.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/my0f1iy5grfj5f4lpdjnwi6dvbqb2rmf-ruby2.5.5-mathematical-1.6.12.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3mk96izc1ds1f9zs8whmpjh1fiz607xk-asciidoctor-2.0.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/spqjjxb3wa6x6vikj55m93fccx3kddak-pinentry-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m35l0sna3fs42hamrrsc0k6ggy6f8107-asciidoctor-2.0.10.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kvgxy7ka86gz12f5dd6m589c5wj2iw6w-gnupg-2.2.17.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/2srflaiagq6p7mz9jgpf9h3f0pll6z5d-gpgme-1.13.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0wwkpz5xfzxxh2zakk0y9ljar2k2nqj3-libndctl-66.drv': 1 dependencies couldn't be built
```

**Additional context**
complete output: https://gist.github.com/eljojo/7f6e21d621e525af9a9f3cd845b45855

**Metadata**
```
 - system: `"armv7l-linux"`
 - host os: `Linux 4.19.20, NixOS, 19.03.git.68aad73 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2`
 - channels(root): `"nixos-19.09pre190687.3f4144c30a6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

cc @hedning @jtojnar since you authored on https://github.com/NixOS/nixpkgs/pull/57027

---
GitHub: https://github.com/NixOS/nixpkgs/issues/67537
