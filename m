From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.9.5 -> 2.11.0
Date: Sat, 21 Jul 2018 23:00:25 +0000
Message-ID: <43924.c406828744@nixpkgs.nixlore.dev>
In-Reply-To: <43924@nixpkgs.nixlore.dev>
References: <43924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43924#issuecomment-406828744
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-darwin [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.43924&attempt_id=2a1f8377-afac-4b4c-b706-c37873d55b42)

Attempted: pari

Partial log (click to expand)
```
if test -n "../src/funclist"; then         mkdir -p "/nix/store/sz88vvcnqaj0kfc8lmgss89wnfd0jxk6-pari-2.11.0/share/pari"/PARI;     ../config/install -m 644 ../src/desc/PARI/822.pm "/nix/store/sz88vvcnqaj0kfc8lmgss89wnfd0jxk6-pari-2.11.0/share/pari"/PARI;     ../config/install -m 644 ../src/desc/pari.desc "/nix/store/sz88vvcnqaj0kfc8lmgss89wnfd0jxk6-pari-2.11.0/share/pari"; fi
if test -d ../data; then cd ../data;       for d in `ls`; do         mkdir -p "/nix/store/sz88vvcnqaj0kfc8lmgss89wnfd0jxk6-pari-2.11.0/share/pari"/$d &&             for f in `ls $d`; do              ../config/install -m 644 $d/$f "/nix/store/sz88vvcnqaj0kfc8lmgss89wnfd0jxk6-pari-2.11.0/share/pari"/$d;       done >/dev/null;      done;         fi
make[1]: Leaving directory '/private/tmp/nix-build-pari-2.11.0.drv-0/pari-2.11.0/Odarwin-x86_64'
post-installation fixup
gzipping man pages under /nix/store/sz88vvcnqaj0kfc8lmgss89wnfd0jxk6-pari-2.11.0/share/man/
strip is /nix/store/8axizw5mf6dx7wip65nbkyrmlkhmjhc5-cctools-binutils-darwin/bin/strip
stripping (with command strip and flags -S) in /nix/store/sz88vvcnqaj0kfc8lmgss89wnfd0jxk6-pari-2.11.0/lib  /nix/store/sz88vvcnqaj0kfc8lmgss89wnfd0jxk6-pari-2.11.0/bin
patching script interpreter paths in /nix/store/sz88vvcnqaj0kfc8lmgss89wnfd0jxk6-pari-2.11.0
/nix/store/sz88vvcnqaj0kfc8lmgss89wnfd0jxk6-pari-2.11.0/share/pari/misc/gpflog: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
/nix/store/sz88vvcnqaj0kfc8lmgss89wnfd0jxk6-pari-2.11.0/share/pari/misc/xgp: interpreter directive changed from "/bin/sh" to "/nix/store/mdzgfbangzw62b6cb48dg0q83sxdy12y-bash-4.4-p23/bin/sh"
```
