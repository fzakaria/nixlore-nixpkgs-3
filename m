From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.9.5 -> 2.11.0
Date: Thu, 26 Jul 2018 15:12:23 +0000
Message-ID: <44129.c408130958@nixpkgs.nixlore.dev>
In-Reply-To: <44129@nixpkgs.nixlore.dev>
References: <44129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44129#issuecomment-408130958
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.44129&attempt_id=35d3277a-6e44-44eb-824a-2aad3cda43cf)

Attempted: pari

Partial log (click to expand)
```
if test -n "../src/funclist"; then         mkdir -p "/nix/store/pf090pf4xi7diqpkgc1bzj8rz8cpk64x-pari-2.11.0/share/pari"/PARI;     ../config/install -m 644 ../src/desc/PARI/822.pm "/nix/store/pf090pf4xi7diqpkgc1bzj8rz8cpk64x-pari-2.11.0/share/pari"/PARI;     ../config/install -m 644 ../src/desc/pari.desc "/nix/store/pf090pf4xi7diqpkgc1bzj8rz8cpk64x-pari-2.11.0/share/pari"; fi
if test -d ../data; then cd ../data;       for d in `ls`; do         mkdir -p "/nix/store/pf090pf4xi7diqpkgc1bzj8rz8cpk64x-pari-2.11.0/share/pari"/$d &&             for f in `ls $d`; do              ../config/install -m 644 $d/$f "/nix/store/pf090pf4xi7diqpkgc1bzj8rz8cpk64x-pari-2.11.0/share/pari"/$d;       done >/dev/null;      done;         fi
make[1]: Leaving directory '/private/tmp/nix-build-pari-2.11.0.drv-0/pari-2.11.0/Odarwin-x86_64'
post-installation fixup
gzipping man pages under /nix/store/pf090pf4xi7diqpkgc1bzj8rz8cpk64x-pari-2.11.0/share/man/
strip is /nix/store/sixx1lfy97125f6hxymbwn64cb8z62p3-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/pf090pf4xi7diqpkgc1bzj8rz8cpk64x-pari-2.11.0/lib  /nix/store/pf090pf4xi7diqpkgc1bzj8rz8cpk64x-pari-2.11.0/bin
patching script interpreter paths in /nix/store/pf090pf4xi7diqpkgc1bzj8rz8cpk64x-pari-2.11.0
/nix/store/pf090pf4xi7diqpkgc1bzj8rz8cpk64x-pari-2.11.0/share/pari/misc/gpflog: interpreter directive changed from "/bin/sh" to "/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/sh"
/nix/store/pf090pf4xi7diqpkgc1bzj8rz8cpk64x-pari-2.11.0/share/pari/misc/xgp: interpreter directive changed from "/bin/sh" to "/nix/store/ryb1pmpqm7xiznq5574lifykqrr30hg6-bash-4.4-p23/bin/sh"
```
