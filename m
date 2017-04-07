From: "sjau" <sjau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS cleanup freed 124 PB (on a 512GB SSD)
Date: Fri, 07 Apr 2017 08:23:22 +0000
Message-ID: <24701@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24701
X-GitHub-Login: sjau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Well, running low on diskspace, so I run my clean script:
```
#!/usr/bin/env bash
nix-env --delete-generations old
nix-collect-garbage
nix-collect-garbage -d
#nix-collect-garbage ----delete-older-than 30d
nix-store --optimise
```
So, in the end NixOS told me that it has freed up 124 PB (on my 512 GB ssd).
```
deleting ‘/nix/store/jng0zvcpa4r23ilrqxzhq3lda932f4x6-system-generators’
deleting ‘/nix/store/r7jkfhp78jlhygrshpribazkdbmpils5-neo-2476’
deleting ‘/nix/store/yg4v2kd29prk92jfwgcn1wyn0lxlm4m0-perl-Sub-Install-0.927’
deleting ‘/nix/store/jigy91i5b0qgg6r9r27bhdnvy6fpiii3-nixos-17.09pre104924.438ac662aa.drv’
deleting ‘/nix/store/2vkwkphrfdyhzscjwpaaw767czzwc13p-nixexprs.tar.xz’
deleting ‘/nix/store/p60kd2hydj2q8h0mynl7lpliyhvmg2n4-dnscrypt-proxy.xml’
deleting ‘/nix/store/3fxz686kx2wpzglykb4amncw3ss7i14f-php.ini’
deleting ‘/nix/store/6ya8nllq4lkiqdbnhs1l16csd40rcpns-smb-dummy.conf’
deleting ‘/nix/store/i90c1qxwrgznzbgfgfnqhqfdmic34ina-gnused-4.4-info’
deleting ‘/nix/store/kpb3nx85m6pr3gqz8z1182a74q2x5061-etc-system.conf’
deleting ‘/nix/store/qa6wk0winj7xzcp48xjcl89ac9wciala-nixos-manpages’
deleting ‘/nix/store/6dmlqjg0jd2inbnq0jfci6ldvmzy3smp-sudoers’
deleting ‘/nix/store/2hn2vhs86ly4va0xx20w98cnahq5nj4x-alsa-lib-1.1.2’
deleting ‘/nix/store/8wccwn84mgbzbn00vxzxsm5lqq0fkq83-runuser.pam’
deleting ‘/nix/store/fvaj7xmajm8p75cmh0vlhl74d8f6iw9a-zip-3.0’
deleting ‘/nix/store/j6bdjwk2a261i0w2w7w9vfxh6j0sm109-libssh-0.7.4’
deleting ‘/nix/store/irdqvz7vx0z8fp1f1p0zznza9kd1nc8c-soxr-0.1.2’
deleting ‘/nix/store/anih7n825g1gb66d0ym7rv254px7jhra-perl-Crypt-SSLeay-0.72’
deleting ‘/nix/store/zv3qhw8g6sa7gc6nrn09zn99a47jmm4b-libfilezilla-0.9.0’
deleting ‘/nix/store/trash’
deleting unused links...
note: currently hard linking saves -25.86 MiB
5676 store paths deleted, 123551626577.41 MiB freed
466.60 MiB freed by hard-linking 79726 files
root@subi:~#
```
However checking my available diskspace shows, that there's not 124PB available, but only 74GB
```
/dev/dm-0                   469G  371G   74G  84% /
````

I was really looking for a 124PB ssd :(

Somewhere it seems to screw up the calculations.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

17.09pre105060.0a6a06346a (Hummingbird)

* Nix version: (run `nix-env --version`)

nix-env (Nix) 1.11.8

* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)

"17.09pre105060.0a6a06346a"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24701
