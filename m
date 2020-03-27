From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python2Packages.faulthandler: 3.1 -> 3.2 and fix build; python2Packages.pytest-faulthandler: remove
Date: Fri, 27 Mar 2020 04:42:36 +0000
Message-ID: <83466.c604811856@nixpkgs.nixlore.dev>
In-Reply-To: <83466@nixpkgs.nixlore.dev>
References: <83466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83466#issuecomment-604811856
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
$ nix-env -f /home/bhipple/.cache/nixpkgs-review/rev-3f921f3a459c6548c70278c6d53ada0e92466dfa/nixpkgs -qaP --xml --out-path --show-trace --meta
44 package updated:
bcc bpftrace can-isotp chipsec digimend-unstable digitalbitbox evdi-unstable evdi-unstable gdata-sharp glibc libselinux mba6x_bl nix-linter-unstable nixpart nixpart php-couchbase php-couchbase php-pcs php-pcs php-php_excel php-php_excel php-php_excel php-php_excel php-php_excel php-php_excel php-v8 php-v8 php-v8 php-v8 php-v8 php-v8 php-v8js php-v8js prl-tools pyblock pyblock python-notify python-notify python2.7-faulthandler (3.1 → 3.2) python2.7-habanero python2.7-handout python2.7-hass-nabucasa qes r8125

3 package removed:
python2.7-pytest-faulthandler (†9.003.02) python3.7-pytest-faulthandler (†9.003.02) python3.8-pytest-faulthandler (†9.003.02)

$ nix build --no-link --keep-going --option build-use-sandbox relaxed -f /home/bhipple/.cache/nixpkgs-review/rev-3f921f3a459c6548c70278c6d53ada0e92466dfa/build.nix
[1 built, 0.0 MiB DL]
43 package marked as broken and skipped:
digitalbitbox gdata-sharp glibcCross linuxPackages_4_4.evdi linuxPackages_hardkernel_4_14.bcc linuxPackages_hardkernel_4_14.bpftrace linuxPackages_hardkernel_4_14.can-isotp linuxPackages_hardkernel_4_14.chipsec linuxPackages_hardkernel_4_14.digimend linuxPackages_hardkernel_4_14.evdi linuxPackages_hardkernel_4_14.mba6x_bl linuxPackages_hardkernel_4_14.prl-tools linuxPackages_hardkernel_4_14.r8125 nix-linter php72Packages-unit.php_excel php72Packages-unit.v8 php72Packages-unit.v8js php72Packages.php_excel php72Packages.v8 php72Packages.v8js php73Packages-unit.php_excel php73Packages-unit.v8 php73Packages.php_excel php73Packages.v8 php74Packages-unit.couchbase php74Packages-unit.pcs php74Packages-unit.php_excel php74Packages-unit.v8 php74Packages.couchbase php74Packages.pcs php74Packages.php_excel php74Packages.v8 python27Packages.habanero python27Packages.handout python27Packages.hass-nabucasa python37Packages.nixpart python37Packages.notify python37Packages.pyblock python38Packages.libselinux python38Packages.nixpart python38Packages.notify python38Packages.pyblock qes

1 package built:
python27Packages.faulthandler
```
OK now I think we have something reasonable to review :)
