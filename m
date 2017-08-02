From: "eschnett" <eschnett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build "libarchive" from source (hash problem)
Date: Wed, 02 Aug 2017 17:58:22 +0000
Message-ID: <27878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/27878
X-GitHub-Login: eschnett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed nix on Red Hat 7.2 where I don't have root access, following https://github.com/eschnett/nix-no-root . Consequently I have to build all packages from source.

I am using `nixpkgs` `release-17.03`.

When I try to install `hwloc`
```
nix-env -f "$NIXROOT/nixpkgs" -i -A hwloc
```
then I receive this error:
```
building path(s) _/home/eschnett/nix/store/nzyafb9xxr0cmld5nz9r9a51cf9y3ydc-cairo-1.14.8.tar.xz_

trying http://cairographics.org/releases/cairo-1.14.8.tar.xz
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   349  100   349    0     0    383      0 --:--:-- --:--:-- --:--:--  7270
100 33.7M  100 33.7M    0     0  2807k      0  0:00:12  0:00:12 --:--:-- 1992k
building path(s) _/home/eschnett/nix/store/4bwh9vpkdgfsdqwp6hkxcx3mkn0n1mf3-98dcbbf0bf4854bf987557e55e55fff7abbf3ea9.patch_

trying https://github.com/libarchive/libarchive/commit/98dcbbf0bf4854bf987557e55e55fff7abbf3ea9.patch
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
100   983    0   983    0     0   3961      0 --:--:-- --:--:-- --:--:--  3995
output path _/home/eschnett/nix/store/4bwh9vpkdgfsdqwp6hkxcx3mkn0n1mf3-98dcbbf0bf4854bf987557e55e55fff7abbf3ea9.patch_ has sha256 hash _0p1w1ikafkhb0lzsplpsks0zm0plxkn1mgnvwm5jvaqinw4l8db3_ when _1934krf5imc9rq1av6immpsfn77pglanhz1csq8j22h9ab87n5z6_ was expected
building path(s) _/home/eschnett/nix/store/3pfjqq5svr5z9yhmax1czh2yxjsdgz52-CGI-4.35.tar.gz_
cannot build derivation _/home/eschnett/nix/store/nkxkk82g4mzdhplhrnx3vy1izih7mzbb-libarchive-3.2.2.drv_: 1 dependencies couldn't be built
cannot build derivation _/home/eschnett/nix/store/ikk7x38900qrs8hzmpdyg9idgxavj9va-cmake-3.7.2.drv_: 1 dependencies couldn't be built
cannot build derivation _/home/eschnett/nix/store/g4ns8hfb6qvcgznrizi50mhs03wx5ivv-llvm-3.9.1.drv_: 1 dependencies couldn't be built
cannot build derivation _/home/eschnett/nix/store/99jpi0hjqw1zwsbj83yh5p2wkrvqshhc-mesa-noglu-17.0.7.drv_: 1 dependencies couldn't be built
killing process 24560
building path(s) _/home/eschnett/nix/store/pf239hdiirk5j3m3f9s72h6zi8wx0q06-Python-2.7.13.tar.xz_
cannot build derivation _/home/eschnett/nix/store/6myyjnpadw5ha1fbj4z5v2s0699skzwz-cairo-1.14.8.drv_: 1 dependencies couldn't be built
killing process 24565
cannot build derivation _/home/eschnett/nix/store/8knjpbi2p49n4qc6z3wcdy2i75x7lbb3-hwloc-1.11.2.drv_: 1 dependencies couldn't be built
error: build of _/home/eschnett/nix/store/8knjpbi2p49n4qc6z3wcdy2i75x7lbb3-hwloc-1.11.2.drv_ failed
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/27878
