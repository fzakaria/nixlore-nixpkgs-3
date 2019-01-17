From: "duairc" <duairc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: quodlibet-full fails to install on nixos-unstable
Date: Thu, 17 Jan 2019 09:35:17 +0000
Message-ID: <53938.c455104775@nixpkgs.nixlore.dev>
In-Reply-To: <53938@nixpkgs.nixlore.dev>
References: <53938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53938#issuecomment-455104775
X-GitHub-Login: duairc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The original bisect command I ran didn't take into account the case where dependencies failed to build, so I had to run it again with a script like the one you suggested. Here's the output of `git bisect log`:

```
git bisect start
# good: [d3d64d0ea1c2fecc19186067337b962f6ac7a474] quodlibet: 4.2.0 -> 4.2.1
git bisect good d3d64d0ea1c2fecc19186067337b962f6ac7a474
# bad: [e0fad4b9c57b6d7f67a9b667cf80850bcca57e30] pulseeffects: 4.4.5 → 4.4.6
git bisect bad e0fad4b9c57b6d7f67a9b667cf80850bcca57e30
# bad: [8e05911ccb73c28b3040cd0a1ef240e655a1e83c] otter-browser: add homepage
git bisect bad 8e05911ccb73c28b3040cd0a1ef240e655a1e83c
# good: [e36c93b3a0f05f2c939a35c245a9a62e8200aa59] Merge pull request #53408 from frlan/Update/Geany/1.34.1
git bisect good e36c93b3a0f05f2c939a35c245a9a62e8200aa59
# skip: [c45e9d0fac5158d90f8c951a2899755181e97dc7] Merge branch 'master' into staging
git bisect skip c45e9d0fac5158d90f8c951a2899755181e97dc7
# skip: [1ba8575f9aacb118467ec20ba34135ce764e6ca6] libcroco: rename from gnome3.libcroco
git bisect skip 1ba8575f9aacb118467ec20ba34135ce764e6ca6
# skip: [aead6e12f96a76a2c1c6b64ba81b18d647e6e3d0] Merge remote-tracking branch 'upstream/master' into staging
git bisect skip aead6e12f96a76a2c1c6b64ba81b18d647e6e3d0
# skip: [5f77bef30b0ce4d43c3a83ae8cca34612965b347] libgxps: rename from gnome3.libgxps
git bisect skip 5f77bef30b0ce4d43c3a83ae8cca34612965b347
# bad: [2e5cb0cb5b6dd9994cc15892b053ae3d59fc1900] offrss: use c++ compiler for linkage
git bisect bad 2e5cb0cb5b6dd9994cc15892b053ae3d59fc1900
# skip: [19f303a1447fbca039c070a5a42604d0ae6f791d] gnupg: 2.2.11 -> 2.2.12
git bisect skip 19f303a1447fbca039c070a5a42604d0ae6f791d
# skip: [4ccba8b26d97b9352098c96928e58fd9ba0d8027] Merge pull request #52031 from Mic92/cross-llvm
git bisect skip 4ccba8b26d97b9352098c96928e58fd9ba0d8027
# skip: [587d8516804387dd7d18464371e343b36a7aa08d] libassuan: 2.5.1 -> 2.5.2
git bisect skip 587d8516804387dd7d18464371e343b36a7aa08d
# skip: [0a996c8ef31eb5ffb55d24dc4703fe0fe29589ff] darwin: use llvm’s dsymutil instead of dummy version
git bisect skip 0a996c8ef31eb5ffb55d24dc4703fe0fe29589ff
# bad: [eb411132703a7e92097df0ae98a74adbed0397f1] qshowdiff: build with a c++ compiler
git bisect bad eb411132703a7e92097df0ae98a74adbed0397f1
# good: [2fe502905edac68c1c3fda41bea70527196498ac] [cpan2nix] perlPackages.IOSocketIP: removed built-in
git bisect good 2fe502905edac68c1c3fda41bea70527196498ac
# skip: [7c094545c551ea3ee30b466771bd6a72875d2748] Merge pull request #52672 from Mic92/coreutils-fixes
git bisect skip 7c094545c551ea3ee30b466771bd6a72875d2748
# skip: [245f7fb1fccc209e281f8546746af40442a4941f] Merge pull request #52825 from r-ryantm/auto-update/nasm
git bisect skip 245f7fb1fccc209e281f8546746af40442a4941f
# good: [22d2b84f0f76acc11c57c71ded207e2653bbef33] Merge master into staging-next
git bisect good 22d2b84f0f76acc11c57c71ded207e2653bbef33
# skip: [ae0f5d2705a34d590f6e439432926f89cfff0744] diceware: 0.9.5 -> 0.9.6
git bisect skip ae0f5d2705a34d590f6e439432926f89cfff0744
# good: [d1e5f0060c5c857664ba6ca5e5804bf9f62de7e4] glibmm: 2.56.0 → 2.58.0
git bisect good d1e5f0060c5c857664ba6ca5e5804bf9f62de7e4
# skip: [fdfb809a9b7ab0b2896682d90b38d8a1489804d7] unbound: 1.8.1 -> 1.8.3
git bisect skip fdfb809a9b7ab0b2896682d90b38d8a1489804d7
# bad: [19061fb79e126c39c53c7aada9db9ea3b2f811d7] svnfs: link with libsvn_subr-1 explicitly
git bisect bad 19061fb79e126c39c53c7aada9db9ea3b2f811d7
# skip: [0e7376f9a293ceeab9e8f51c2e24ac313761c897] Merge pull request #52708 from jtojnar/vala-up
git bisect skip 0e7376f9a293ceeab9e8f51c2e24ac313761c897
# skip: [ddd0570617c5ec408edd272fd7cbc757f6d5d2be] Merge pull request #52014 from hedning/fix-darwin-valgrind
git bisect skip ddd0570617c5ec408edd272fd7cbc757f6d5d2be
# skip: [92840ab94441ae8a2850890926663486cabae58b] Merge pull request #51600 from eburimu/fix/cross-extlinux-conf-builder
git bisect skip 92840ab94441ae8a2850890926663486cabae58b
# bad: [472c14af6023a2f9b18f8980e2ec60f940526712] k2pdfopt: link with pthreads explicitly
git bisect bad 472c14af6023a2f9b18f8980e2ec60f940526712
# skip: [b4c56f90ac259afb2e77784485308629438f1118] iana-etc: 20180905 -> 20181219
git bisect skip b4c56f90ac259afb2e77784485308629438f1118
# skip: [fcce28f1af9e89cbce9d0c32899af25240c1d751] docs: Small change to Rust guide to be more cross friendly
git bisect skip fcce28f1af9e89cbce9d0c32899af25240c1d751
# skip: [2972f871151e1fcad066bfd1a79831ed18392a48] Merge pull request #52573 from dtzWill/fix/cups-patches
git bisect skip 2972f871151e1fcad066bfd1a79831ed18392a48
# skip: [2526f9f157465cfc66385ea3213ed833a3944c43] python37: remove references to openssl.dev
git bisect skip 2526f9f157465cfc66385ea3213ed833a3944c43
# skip: [e022e80989de895d9ab86bd57a60178eed9a31f2] libatomic_ops: 7.6.6 -> 7.6.8
git bisect skip e022e80989de895d9ab86bd57a60178eed9a31f2
# skip: [2c76519900eb2955de74b68db9c8e2446a47ca37] vte, vte_290, vte-ng: rename frome gnome3.vte*
git bisect skip 2c76519900eb2955de74b68db9c8e2446a47ca37
# good: [6b92dd38e1950b6f3ba85fb2d65292706c831e99] memcached: fix cross-compiling
git bisect good 6b92dd38e1950b6f3ba85fb2d65292706c831e99
# skip: [8032edf6af80e6fb435757f81c262127aaf0fa21] libpfm: use placeholder for PREFIX
git bisect skip 8032edf6af80e6fb435757f81c262127aaf0fa21
# skip: [e6f7f2928f668262577125290dc90ad8df12e724] darwin: 10.11 → 10.12
git bisect skip e6f7f2928f668262577125290dc90ad8df12e724
# skip: [fed7914539d6afaae6bb6f18197d060a74944173] Merge branch 'staging' into make-perl-pathd
git bisect skip fed7914539d6afaae6bb6f18197d060a74944173
# good: [c3e967dc35df430bfe07a2df1be5af1d4ac7a389] libmilter: fix cross-build
git bisect good c3e967dc35df430bfe07a2df1be5af1d4ac7a389
# skip: [0a2efa121d7b3a291baa04c0abcd8e7d1c7a419f] Merge pull request #52599 from lopsided98/libpfm-cross
git bisect skip 0a2efa121d7b3a291baa04c0abcd8e7d1c7a419f
# skip: [a6d4a0c53c88bf47482b17665fe2675f4cc82bb2] valgrind: fix build on darwin
git bisect skip a6d4a0c53c88bf47482b17665fe2675f4cc82bb2
# skip: [15bd1279495fa9e6824c3e6c8245b394d61b3454] harfbuzz: 2.1.0 -> 2.2.0
git bisect skip 15bd1279495fa9e6824c3e6c8245b394d61b3454
# skip: [1d6b0eb7dd7264eec2b3527187280fbe23352be0] lldb: add cf-private on darwin
git bisect skip 1d6b0eb7dd7264eec2b3527187280fbe23352be0
# skip: [ec7423fdc3518689ec84c3a2cb2686cf722c891c] Merge pull request #52840 from jtojnar/pygobject-3.30.4
git bisect skip ec7423fdc3518689ec84c3a2cb2686cf722c891c
# skip: [6f78e300a1d27baa5a4fd05a5cb17e95b422b1c1] Merge pull request #51881 from matthewbauer/static-fixes
git bisect skip 6f78e300a1d27baa5a4fd05a5cb17e95b422b1c1
# skip: [bf174887e53ebe85cdfba2cd404fb0d47c8586da] cups: 2.2.6 -> 2.2.9
git bisect skip bf174887e53ebe85cdfba2cd404fb0d47c8586da
# bad: [6910266b0173e5ac8cccc0a5932483596abfa2c2] flatpak: link with pthreads explicitly
git bisect bad 6910266b0173e5ac8cccc0a5932483596abfa2c2
# skip: [2dd13d4ba0fb22bf5b6e86ddcb916075e070a455] nixos/glusterfs: remove unused PYTHONPATH
git bisect skip 2dd13d4ba0fb22bf5b6e86ddcb916075e070a455
# skip: [ec040d9b2206e60e1dc86dbfab3b1942490f3c48] cups: drop patches
git bisect skip ec040d9b2206e60e1dc86dbfab3b1942490f3c48
# skip: [10afccf1455167972b559f32b3b1495a07593cf1] Merge staging-next into staging
git bisect skip 10afccf1455167972b559f32b3b1495a07593cf1
# skip: [8fcabc9ee66dc0a7f17c647667fc47155383ec9b] Merge pull request #52568 from Mic92/pypy-fix
git bisect skip 8fcabc9ee66dc0a7f17c647667fc47155383ec9b
# skip: [7a3cf0fbca367538dc580aee0d5a26c7ee67097d] libssh: 0.8.4 -> 0.8.5
git bisect skip 7a3cf0fbca367538dc580aee0d5a26c7ee67097d
# skip: [855777ad22e056557d8e8a8c71aebb156f21a711] wrap-python: fix pypy site-packages path
git bisect skip 855777ad22e056557d8e8a8c71aebb156f21a711
# skip: [84557733f772f60db1d8a48a5aaeeca9513d56f7] rust: Remove unused `buildRustPackage` from binaryBuild.nix
git bisect skip 84557733f772f60db1d8a48a5aaeeca9513d56f7
# skip: [fd463810ae7a453b4cccea44d3076e2cfadd00c7] llvm_6: fix cross-compilation
git bisect skip fd463810ae7a453b4cccea44d3076e2cfadd00c7
# skip: [702168a67cf6aa0f70c74a5c03599e3d1edbcc5e] gsound: rename from gnome3.gsound
git bisect skip 702168a67cf6aa0f70c74a5c03599e3d1edbcc5e
# good: [acb144a477a4086715366a0f90e3d34f0daa30fb] jansson: 2.11 -> 2.12
git bisect good acb144a477a4086715366a0f90e3d34f0daa30fb
# skip: [634eaf80b22ea3e22e762f36488ff3eee686e94b] folks: rename from gnome3.folks
git bisect skip 634eaf80b22ea3e22e762f36488ff3eee686e94b
# good: [3183342fc16cb3f1201a475f53d4d26767f7b2e9] libgpgerror: 1.32 -> 1.33
git bisect good 3183342fc16cb3f1201a475f53d4d26767f7b2e9
# skip: [c6eece711e86acb7a93a8726eef4f92417356a2b] libmediaart: rename from gnome3.libmediaart
git bisect skip c6eece711e86acb7a93a8726eef4f92417356a2b
# good: [9ab67898f75be85acc2406f2110690b16d1f9b0a] treewide: use "buildPackages" darwin for bootstrap_cmds
git bisect good 9ab67898f75be85acc2406f2110690b16d1f9b0a
# good: [6f900b11698a7d1a5ea0dfa9a231408e6d10dcd2] [cpan2nix] perlPackages.ExtUtilsCBuilder: removed built-in
git bisect good 6f900b11698a7d1a5ea0dfa9a231408e6d10dcd2
# skip: [d6ab3a534fc7ee156c5d457acbb122ea81d8ce2a] libgdata: rename from gnome3.libgdata
git bisect skip d6ab3a534fc7ee156c5d457acbb122ea81d8ce2a
# good: [c6d83f297df6e92e585cf3c583899dfb096aa73b] valgrind: fix cross-build
git bisect good c6d83f297df6e92e585cf3c583899dfb096aa73b
# skip: [ee9bfb40b0e8ed24480c07fdcf49337fbac5c41a] python: scipy: 1.1.0 -> 1.2.0
git bisect skip ee9bfb40b0e8ed24480c07fdcf49337fbac5c41a
# skip: [3cb3a24ce96cf08106329954427d589dca6b3e00] go_1_10: 1.10.3 -> 1.10.7
git bisect skip 3cb3a24ce96cf08106329954427d589dca6b3e00
# skip: [ff22d90308d404dede8319fa6e22502ea058d3aa] mesa_noglu: fix build
git bisect skip ff22d90308d404dede8319fa6e22502ea058d3aa
# skip: [517f2d392ee66f9237c553ef795aff8cf650d32c] airstrike: link with libm explicitly
git bisect skip 517f2d392ee66f9237c553ef795aff8cf650d32c
# skip: [192f4171d8a9cb7f2e675b4b96f16770bcf2bd15] llvm: allow passing arbitrary targets
git bisect skip 192f4171d8a9cb7f2e675b4b96f16770bcf2bd15
# skip: [4027966602c1d3bfac7091e390c2cf678115d59f] dejagnu: 1.6.1 -> 1.6.2
git bisect skip 4027966602c1d3bfac7091e390c2cf678115d59f
# skip: [0faa9008d50c5994cda0300b9be934e262d50f0f] fluidsynth: 2.0.1 -> 2.0.2
git bisect skip 0faa9008d50c5994cda0300b9be934e262d50f0f
# skip: [8cb2d3576064a2c5f591349260219fd7489c8c23] darwin: fix typos in install scripts
git bisect skip 8cb2d3576064a2c5f591349260219fd7489c8c23
# skip: [ce7a6c5217b258d3bfa9ab5d3341b8dcf7becafd] zeromq: 4.2.5 -> 4.3.0
git bisect skip ce7a6c5217b258d3bfa9ab5d3341b8dcf7becafd
# skip: [8505e710e707b2e425379dc356721194f742d8d0] Revert "darwin 10.12 commits"
git bisect skip 8505e710e707b2e425379dc356721194f742d8d0
# skip: [07a6bc6ab21a9708ff6bd684aa9f9a0375d32f6b] x265: fix build on ARM
git bisect skip 07a6bc6ab21a9708ff6bd684aa9f9a0375d32f6b
# skip: [070290bda7972072a531c7e79a29bd005ebb84df] Merge master into staging-next
git bisect skip 070290bda7972072a531c7e79a29bd005ebb84df
# skip: [cc30e486246c5e399d812e87e7f6c2fc38760d74] Merge pull request #52481 from Mic92/python37-cross
git bisect skip cc30e486246c5e399d812e87e7f6c2fc38760d74
# skip: [d0dc91d24f643ca2cb6901f80a641099db975966] darwin: bump apple_sdks to 10.12
git bisect skip d0dc91d24f643ca2cb6901f80a641099db975966
# skip: [0a35c5cc8ca13ea185d9092db641da7fb1aed05c] coreutils: fix unprivileged sandbox build
git bisect skip 0a35c5cc8ca13ea185d9092db641da7fb1aed05c
# skip: [2d0875969086ae46eb58845235e69d699a40febc] Merge staging into staging-next
git bisect skip 2d0875969086ae46eb58845235e69d699a40febc
# skip: [1b146a8c6f55b23981c3817d8346f95bb3a799fe] treewide: remove paxutils from stdenv
git bisect skip 1b146a8c6f55b23981c3817d8346f95bb3a799fe
# skip: [435565d58d12dc04a917329a0008c104808789c0] libinput: 1.12.3 -> 1.12.4
git bisect skip 435565d58d12dc04a917329a0008c104808789c0
# skip: [903e0de62cfbbdead65ab8c29191f791022d94e8] python3.pkgs.pygobject3: 3.30.2 → 3.30.4
git bisect skip 903e0de62cfbbdead65ab8c29191f791022d94e8
# skip: [d1dfc9218744bbd0fe961ffcb96c3e638d55cf7b] Merge pull request #47678 from matthewbauer/landmarks
git bisect skip d1dfc9218744bbd0fe961ffcb96c3e638d55cf7b
# good: [d4576f77aa97b1805aecd64710f9a27ac20d339c] librsvg: 2.44.9 → 2.44.10
git bisect good d4576f77aa97b1805aecd64710f9a27ac20d339c
# skip: [59ec6b559d0af8ab790f533cc206363ebb34cf84] Merge pull request #52256 from matthewbauer/52148-fix
git bisect skip 59ec6b559d0af8ab790f533cc206363ebb34cf84
# skip: [73d537672db04cb0273842f8adf9164a73450f57] xcbuild: set -Wno-error
git bisect skip 73d537672db04cb0273842f8adf9164a73450f57
# skip: [1954e6a9493de153b4670e118e1b096304e72962] totem-pl-parser: rename from gnome3.totem-pl-parser
git bisect skip 1954e6a9493de153b4670e118e1b096304e72962
# bad: [12c733c292ae04deb1927d628479db71ce84e1be] fileshelter: link with pthreads explicitly
git bisect bad 12c733c292ae04deb1927d628479db71ce84e1be
# skip: [f6afec36fa28bfd8d1ccfe7bce52e379fd85757e] gfbgraph: rename from gnome3.gfbgraph
git bisect skip f6afec36fa28bfd8d1ccfe7bce52e379fd85757e
# good: [6a9a53347679b553f60a747f89a80a679a1f806e] perl-packages.nix: put removed modules under config.allowAliases
git bisect good 6a9a53347679b553f60a747f89a80a679a1f806e
# good: [054b938c5cd7e675c5526eaf888845e721286aea] libXt: fix cross-build
git bisect good 054b938c5cd7e675c5526eaf888845e721286aea
# good: [1feaf340784cd401105a2b5a085e0a55f7a7452a] atkmm: 2.24.2 → 2.28.0
git bisect good 1feaf340784cd401105a2b5a085e0a55f7a7452a
# skip: [6dbaee85089501d0944580db3b298701e5560a07] Merge pull request #52276 from r-ryantm/auto-update/jansson
git bisect skip 6dbaee85089501d0944580db3b298701e5560a07
# bad: [580125f6fc88e39276688e035602cd3674f456a7] box2d: don't build examples
git bisect bad 580125f6fc88e39276688e035602cd3674f456a7
# skip: [d406ea6d8e53543d3c8bd9d0c951062dc0aca724] Merge pull request #52772 from jtojnar/mesa-noglu-fix
git bisect skip d406ea6d8e53543d3c8bd9d0c951062dc0aca724
# skip: [092e3b50a8ff501a6ad1caf20165d2284d1ad5cb] Merge master into staging-next
git bisect skip 092e3b50a8ff501a6ad1caf20165d2284d1ad5cb
# skip: [87d993f64182afd56010e8cee24a11a82b08ea1d] fix update-python-libraries
git bisect skip 87d993f64182afd56010e8cee24a11a82b08ea1d
# skip: [ec1f78d1cb6ac86743ffb797bf88d4633b91e733] darwin.libunwind: fix hash
git bisect skip ec1f78d1cb6ac86743ffb797bf88d4633b91e733
# skip: [ef935fa1016ba6209a8882f4ccd776c5272a4359] Merge branch 'master' into staging
git bisect skip ef935fa1016ba6209a8882f4ccd776c5272a4359
# skip: [976cf1498397a5f7af8a30aa4106568fc5b3cf5d] gitg: fix build with latest libgitg2-glib
git bisect skip 976cf1498397a5f7af8a30aa4106568fc5b3cf5d
# skip: [b2e71e942d852943d010e5174320323b57d9357e] Merge pull request #51754 from r-ryantm/auto-update/v4l-utils
git bisect skip b2e71e942d852943d010e5174320323b57d9357e
# skip: [cc506381761d84bd0047cabba7151ad516fa8a32] libgit2: 0.26.6 → 0.27.7
git bisect skip cc506381761d84bd0047cabba7151ad516fa8a32
# skip: [d030db0fc01fd847bda892d446bf57fdf4a90140] glib: 2.58.1 -> 2.58.2
git bisect skip d030db0fc01fd847bda892d446bf57fdf4a90140
# skip: [e039310f9673d8e4d4975c0aa97e7b294536e4b5] python.pkgs.importlib-resources: invoke tests differently
git bisect skip e039310f9673d8e4d4975c0aa97e7b294536e4b5
# skip: [425112151db3b05fec01e86cb10c90b4037e9367] darwin: remove missing symbols
git bisect skip 425112151db3b05fec01e86cb10c90b4037e9367
# skip: [1122e65e1999cb2d0d71ef0b6855b3f7b6b5a4ab] Merge pull request #52539 from dtzWill/update/glib-2.58.2
git bisect skip 1122e65e1999cb2d0d71ef0b6855b3f7b6b5a4ab
# skip: [d5d15828b51a7d4fd7eee82c6e9a1b261aa49115] Merge pull request #52749 from jtojnar/gtk-update
git bisect skip d5d15828b51a7d4fd7eee82c6e9a1b261aa49115
# skip: [e45ca47f145a428b146907d4a1fbdb61adf72053] Merge staging-next into staging
git bisect skip e45ca47f145a428b146907d4a1fbdb61adf72053
# good: [f5e2228708de5bfdaca9aadb41888916fbd04234] nasm: 2.14 -> 2.14.01
git bisect good f5e2228708de5bfdaca9aadb41888916fbd04234
# skip: [14b2dcea8f62b8992d9fc7c74f5b9b62a989affb] python37: fix cross-compilation
git bisect skip 14b2dcea8f62b8992d9fc7c74f5b9b62a989affb
# good: [b11fa4b69f9ea2f6a31a3b2faf0e3620907dea70] libv4l: 1.16.0 -> 1.16.2
git bisect good b11fa4b69f9ea2f6a31a3b2faf0e3620907dea70
# skip: [c6aaeb3cc1b0ff202f2aa0236f120df7d3a533f6] Merge pull request #52254 from matthewbauer/47886-fix
git bisect skip c6aaeb3cc1b0ff202f2aa0236f120df7d3a533f6
# good: [707c059eb233b61e0cb9371e81236690ac89bb7d] znapzend: fix eval
git bisect good 707c059eb233b61e0cb9371e81236690ac89bb7d
# skip: [1148ce1b601fd0e64088458014cecd08bc2b8e1e] Merge pull request #52062 from volth/perl526-drop
git bisect skip 1148ce1b601fd0e64088458014cecd08bc2b8e1e
# bad: [0b0430928b7fd12e36239ad6c8e0a5681e0a44fc] bitmeter: fix libm underlinking
git bisect bad 0b0430928b7fd12e36239ad6c8e0a5681e0a44fc
# skip: [0f0179c2fa6ac404d2f54f159cd43716b22e5b07] librest: rename from gnome3.rest
git bisect skip 0f0179c2fa6ac404d2f54f159cd43716b22e5b07
# bad: [8fe36d7285824606573d286849acc90a3ea874d0] autopanosiftc: fix libm underlinking
git bisect bad 8fe36d7285824606573d286849acc90a3ea874d0
# good: [048c48f405980b8ecad27150a9430ae035760601] libXinerama: fix cross-compilation
git bisect good 048c48f405980b8ecad27150a9430ae035760601
# skip: [921d046537f6d7f0fc0db07b7aa46be7e9df030b] git: wrap git-credential-netrc to set PERL5LIB (#50992)
git bisect skip 921d046537f6d7f0fc0db07b7aa46be7e9df030b
# skip: [df89d4ce4100413e873ae05efae0b174ede83a6f] libpeas: rename from gnome3.libpeas
git bisect skip df89d4ce4100413e873ae05efae0b174ede83a6f
# skip: [e7040637e5ea16a61523b2187f56e1b40d32fec8] ahoviewer: link with pthread explicitly
git bisect skip e7040637e5ea16a61523b2187f56e1b40d32fec8
# skip: [9ab61ab8e2c5b7a40f2f0f8a044e6c8d15d10158] Merge staging-next into staging
git bisect skip 9ab61ab8e2c5b7a40f2f0f8a044e6c8d15d10158
# skip: [adcf4aa5241f8dc37195d9bcbce27a80b913a512] lldb: use provided INSTALL_NAME_DIR
git bisect skip adcf4aa5241f8dc37195d9bcbce27a80b913a512
# skip: [878d289c6ff4d87e344d8ee3481ded0e8d110bb7] libgepub: rename from gnome3.libgepub
git bisect skip 878d289c6ff4d87e344d8ee3481ded0e8d110bb7
# skip: [6edd82d02c8cbda4d6c4a3532af26841a8863f5f] a2jmidid: fix pthread linkage
git bisect skip 6edd82d02c8cbda4d6c4a3532af26841a8863f5f
# skip: [e97dd0788626d4654c1224a434ddbf435472a36f] eigen: 3.3.5 -> 3.3.7
git bisect skip e97dd0788626d4654c1224a434ddbf435472a36f
# skip: [030f66400db0ce32f988045e5b35b27d75f2fe33] darwin.adv_cmds: fix build
git bisect skip 030f66400db0ce32f988045e5b35b27d75f2fe33
# skip: [4c5a5dc6270d0552f71937d5d73cc36a7f3a2326] Merge pull request #52715 from jtojnar/poppler-0.72
git bisect skip 4c5a5dc6270d0552f71937d5d73cc36a7f3a2326
# skip: [ce2d980be8f146d88fda3037cd0b476ad2014ed5] go: 1.11.2 -> 1.11.4
git bisect skip ce2d980be8f146d88fda3037cd0b476ad2014ed5
# skip: [8e811ec295424649bd7fca81ec136e2d28bf8230] qt5: 5.11 -> 5.12
git bisect skip 8e811ec295424649bd7fca81ec136e2d28bf8230
# skip: [2da31b80bb53000476b0a5ddcf7d76a44a15bfe4] Merge master into staging-next
git bisect skip 2da31b80bb53000476b0a5ddcf7d76a44a15bfe4
# skip: [5a8660bd29f0cd327cc27da186e234ddb03a02e3] curl: 7.62.0 -> 7.63.0
git bisect skip 5a8660bd29f0cd327cc27da186e234ddb03a02e3
# skip: [fdc6caf14497fab306b09c794adce6582c128d21] nss: 3.40.1 -> 3.41
git bisect skip fdc6caf14497fab306b09c794adce6582c128d21
# skip: [c30247407706ba2ee4fade67c1055eef1148c1d0] binutils: remove dtneeded.patch
git bisect skip c30247407706ba2ee4fade67c1055eef1148c1d0
# skip: [4f522648cbb80a3f733ac33898191106c5eb1ec2] darwin: fix *_cmds installation
git bisect skip 4f522648cbb80a3f733ac33898191106c5eb1ec2
# skip: [bf49bfc81b67c7daf680ff911e13c9222ed0207c] mesa: 18.2.6 -> 18.3.1
git bisect skip bf49bfc81b67c7daf680ff911e13c9222ed0207c
# skip: [472b70af810b20d797371a362c54a5388c188a4c] libgit2-glib: 0.26.4 → 0.27.7
git bisect skip 472b70af810b20d797371a362c54a5388c188a4c
# skip: [61e9fc2e52db45960d0d341b6264818a8a2f2189] cups: 2.2.9 -> 2.2.10
git bisect skip 61e9fc2e52db45960d0d341b6264818a8a2f2189
# skip: [3c0edcbb4575e3bf18b9781a35d5cea86063161b] Merge pull request #52224 from r-ryantm/auto-update/libwacom
git bisect skip 3c0edcbb4575e3bf18b9781a35d5cea86063161b
# skip: [db0211c6bc16827a7bcc23f807c6b3703b1452a5] Merge pull request #52487 from dtzWill/update/libinput-1.12.4
git bisect skip db0211c6bc16827a7bcc23f807c6b3703b1452a5
# skip: [a1d297374df55c30b8b74834a85924e9dc739dda] darwin.hfs: put headers in hfs/ directory
git bisect skip a1d297374df55c30b8b74834a85924e9dc739dda
# skip: [7ca5ec11b0333b74f0dbb13518953b8f830ce0bd] libgee: rename from gnome3.libgee
git bisect skip 7ca5ec11b0333b74f0dbb13518953b8f830ce0bd
# skip: [a94a32105703501d7747e850b8e7c4d6af0e5df0] Merge pull request #52378 from alyssais/nss
git bisect skip a94a32105703501d7747e850b8e7c4d6af0e5df0
# skip: [f17dd04f12a6eccdf613968efca38cfd0edfd2c0] extlinux-conf: fix cross compilation
git bisect skip f17dd04f12a6eccdf613968efca38cfd0edfd2c0
# skip: [515a0f53e4f1cb13357e1e7681db02122547cff5] Merge pull request #52049 from ben0x539/go1.11.3
git bisect skip 515a0f53e4f1cb13357e1e7681db02122547cff5
# bad: [9e551aee94426498dfecbc0e5f26504009667778] artha: fix libgio-2.0 underlinking
git bisect bad 9e551aee94426498dfecbc0e5f26504009667778
# skip: [e5271b72cc80539f2c57404541cb186ccd2cd507] Merge pull request #52879 from worldofpeace/move-gnome-libs-toplevel
git bisect skip e5271b72cc80539f2c57404541cb186ccd2cd507
# good: [6d2edfb0b86927319de59dcd6c98f9a66cd57f65] treewide: remove aliases evaluated to `null`
git bisect good 6d2edfb0b86927319de59dcd6c98f9a66cd57f65
# skip: [0b14f7896d18fed387acfa9347719112b42db0c0] libgnomekbd: rename from gnome3.libgnomekbd
git bisect skip 0b14f7896d18fed387acfa9347719112b42db0c0
# bad: [6b0d3da79f46a127150f920f089157498a415f24] a52dec: build shared libraries
git bisect bad 6b0d3da79f46a127150f920f089157498a415f24
# skip: [c1599d29d914faa6222915c6342ae73533523b1a] gcr: rename from gnome3.gcr
git bisect skip c1599d29d914faa6222915c6342ae73533523b1a
# good: [3148c89b3cae9f508001b80e674f3578474480cc] openjpeg: fix includedir in cmake config files
git bisect good 3148c89b3cae9f508001b80e674f3578474480cc
# skip: [73f32e7e58a6fef3e6db0f3caadafb6724487e38] gexiv2: rename from gnome3.gexiv2
git bisect skip 73f32e7e58a6fef3e6db0f3caadafb6724487e38
# good: [754185b8d1916623a3bd4f5ffc1f915c1417541d] libwacom: 0.31 -> 0.32
git bisect good 754185b8d1916623a3bd4f5ffc1f915c1417541d
# skip: [38582b0f32c4972836832062e7104dd15f08c7e6] libzapojit: rename from gnome3.libzapojit
git bisect skip 38582b0f32c4972836832062e7104dd15f08c7e6
# good: [d4baea0c509dfa1a234852338b9e756233d3b7ca] vala_0_40: 0.40.11 → 0.40.12
git bisect good d4baea0c509dfa1a234852338b9e756233d3b7ca
# good: [6d36caab188bdf80a8842a5e1144022b28a16a47] cups-filters: 1.20.4 → 1.21.6
git bisect good 6d36caab188bdf80a8842a5e1144022b28a16a47
# good: [e16ec2920a785f5183ea2c10a051772abc8c6404] texlive.bin.core-big: use postPatch from .core
git bisect good e16ec2920a785f5183ea2c10a051772abc8c6404
# skip: [bb9557eb7ca623ac9c12bae1fe4f95c9e290d27d] lib.makePerlPath -> perlPackages.makePerlPath
git bisect skip bb9557eb7ca623ac9c12bae1fe4f95c9e290d27d
# skip: [93a6f4414cab403362c3c6c2e47058367f013160] geocode-glib: rename from gnome3.geocode-glib
git bisect skip 93a6f4414cab403362c3c6c2e47058367f013160
# skip: [1d7317e2d5e03c217601d707dec5675acf7ac4b9] Merge pull request #52204 from r-ryantm/auto-update/libatomic_ops
git bisect skip 1d7317e2d5e03c217601d707dec5675acf7ac4b9
# skip: [cbf9402574a51b27b64a2fc1c731b0df6ee7f464] libcap: 2.25 -> 2.26
git bisect skip cbf9402574a51b27b64a2fc1c731b0df6ee7f464
# skip: [a51ea85fa503da8050764bfea4a2dd16cff2237b] Merge pull request #51687 from dtzWill/update/libgpgerror-1.33
git bisect skip a51ea85fa503da8050764bfea4a2dd16cff2237b
# skip: [f5b9c469efa0881f2b087183bd3455dffbfacfe2] Merge pull request #52100 from volth/make-perl-pathd
git bisect skip f5b9c469efa0881f2b087183bd3455dffbfacfe2
# skip: [4bdf36d1560d722b13f0a90aeacdc6afe71d9c68] aegisub: link with pthread explicitly
git bisect skip 4bdf36d1560d722b13f0a90aeacdc6afe71d9c68
# skip: [3ca8d0f814cd752189256a98724e755f1266c423] libgweather: rename from gnome3.libgweather
git bisect skip 3ca8d0f814cd752189256a98724e755f1266c423
# skip: [ba5cba0b0da4e3a5e89dd302b289fcf0ca7e0ae3] Merge pull request #51893 from Mic92/cross-fixes-2
git bisect skip ba5cba0b0da4e3a5e89dd302b289fcf0ca7e0ae3
# skip: [51088d7d96cbb38260aeda24d1599e1997e5ec86] gnome-menus: rename from gnome3.gnome-menus
git bisect skip 51088d7d96cbb38260aeda24d1599e1997e5ec86
# good: [73ed35d72f5e83c0a7c518d1e9bb917e0ca2a41c] vala_0_42: 0.42.3 → 0.42.4
git bisect good 73ed35d72f5e83c0a7c518d1e9bb917e0ca2a41c
# skip: [5dac5e1f9906cd241efd20a277b2ff80de84e87e] Merge pull request #52068 from jtojnar/libglib2-0.27
git bisect skip 5dac5e1f9906cd241efd20a277b2ff80de84e87e
# skip: [e84bd8db9f6ebacd46e21009e40c0a402930dc5b] llvm_7: fix cross-compilation
git bisect skip e84bd8db9f6ebacd46e21009e40c0a402930dc5b
# skip: [4c40adceb983a17e1c94376a5a9000c6e4395c25] libgit2-glib: move to top-level
git bisect skip 4c40adceb983a17e1c94376a5a9000c6e4395c25
# good: [c387a82979abe1227244ce1908ea9ee3f94f016e] python3.pkgs.pygobject3: 3.30.2 → 3.30.4
git bisect good c387a82979abe1227244ce1908ea9ee3f94f016e
# skip: [d17273394bcbd8dc9e496877001aacd234c16181] dbus_cplusplus: disable tests
git bisect skip d17273394bcbd8dc9e496877001aacd234c16181
# only skipped commits left to test
# possible first bad commit: [6b0d3da79f46a127150f920f089157498a415f24] a52dec: build shared libraries
# possible first bad commit: [d17273394bcbd8dc9e496877001aacd234c16181] dbus_cplusplus: disable tests
# possible first bad commit: [517f2d392ee66f9237c553ef795aff8cf650d32c] airstrike: link with libm explicitly
# possible first bad commit: [e7040637e5ea16a61523b2187f56e1b40d32fec8] ahoviewer: link with pthread explicitly
# possible first bad commit: [4bdf36d1560d722b13f0a90aeacdc6afe71d9c68] aegisub: link with pthread explicitly
# possible first bad commit: [6edd82d02c8cbda4d6c4a3532af26841a8863f5f] a2jmidid: fix pthread linkage
# possible first bad commit: [030f66400db0ce32f988045e5b35b27d75f2fe33] darwin.adv_cmds: fix build
# possible first bad commit: [8cb2d3576064a2c5f591349260219fd7489c8c23] darwin: fix typos in install scripts
# possible first bad commit: [8505e710e707b2e425379dc356721194f742d8d0] Revert "darwin 10.12 commits"
# possible first bad commit: [2da31b80bb53000476b0a5ddcf7d76a44a15bfe4] Merge master into staging-next
# possible first bad commit: [092e3b50a8ff501a6ad1caf20165d2284d1ad5cb] Merge master into staging-next
# possible first bad commit: [070290bda7972072a531c7e79a29bd005ebb84df] Merge master into staging-next
# possible first bad commit: [ec1f78d1cb6ac86743ffb797bf88d4633b91e733] darwin.libunwind: fix hash
# possible first bad commit: [4f522648cbb80a3f733ac33898191106c5eb1ec2] darwin: fix *_cmds installation
# possible first bad commit: [d0dc91d24f643ca2cb6901f80a641099db975966] darwin: bump apple_sdks to 10.12
# possible first bad commit: [a1d297374df55c30b8b74834a85924e9dc739dda] darwin.hfs: put headers in hfs/ directory
# possible first bad commit: [2d0875969086ae46eb58845235e69d699a40febc] Merge staging into staging-next
# possible first bad commit: [10afccf1455167972b559f32b3b1495a07593cf1] Merge staging-next into staging
# possible first bad commit: [e039310f9673d8e4d4975c0aa97e7b294536e4b5] python.pkgs.importlib-resources: invoke tests differently
# possible first bad commit: [245f7fb1fccc209e281f8546746af40442a4941f] Merge pull request #52825 from r-ryantm/auto-update/nasm
# possible first bad commit: [1122e65e1999cb2d0d71ef0b6855b3f7b6b5a4ab] Merge pull request #52539 from dtzWill/update/glib-2.58.2
# possible first bad commit: [2526f9f157465cfc66385ea3213ed833a3944c43] python37: remove references to openssl.dev
# possible first bad commit: [ae0f5d2705a34d590f6e439432926f89cfff0744] diceware: 0.9.5 -> 0.9.6
# possible first bad commit: [e45ca47f145a428b146907d4a1fbdb61adf72053] Merge staging-next into staging
# possible first bad commit: [e5271b72cc80539f2c57404541cb186ccd2cd507] Merge pull request #52879 from worldofpeace/move-gnome-libs-toplevel
# possible first bad commit: [d030db0fc01fd847bda892d446bf57fdf4a90140] glib: 2.58.1 -> 2.58.2
# possible first bad commit: [51088d7d96cbb38260aeda24d1599e1997e5ec86] gnome-menus: rename from gnome3.gnome-menus
# possible first bad commit: [2c76519900eb2955de74b68db9c8e2446a47ca37] vte, vte_290, vte-ng: rename frome gnome3.vte*
# possible first bad commit: [0b14f7896d18fed387acfa9347719112b42db0c0] libgnomekbd: rename from gnome3.libgnomekbd
# possible first bad commit: [702168a67cf6aa0f70c74a5c03599e3d1edbcc5e] gsound: rename from gnome3.gsound
# possible first bad commit: [c1599d29d914faa6222915c6342ae73533523b1a] gcr: rename from gnome3.gcr
# possible first bad commit: [1954e6a9493de153b4670e118e1b096304e72962] totem-pl-parser: rename from gnome3.totem-pl-parser
# possible first bad commit: [634eaf80b22ea3e22e762f36488ff3eee686e94b] folks: rename from gnome3.folks
# possible first bad commit: [73f32e7e58a6fef3e6db0f3caadafb6724487e38] gexiv2: rename from gnome3.gexiv2
# possible first bad commit: [f6afec36fa28bfd8d1ccfe7bce52e379fd85757e] gfbgraph: rename from gnome3.gfbgraph
# possible first bad commit: [c6eece711e86acb7a93a8726eef4f92417356a2b] libmediaart: rename from gnome3.libmediaart
# possible first bad commit: [38582b0f32c4972836832062e7104dd15f08c7e6] libzapojit: rename from gnome3.libzapojit
# possible first bad commit: [0f0179c2fa6ac404d2f54f159cd43716b22e5b07] librest: rename from gnome3.rest
# possible first bad commit: [3ca8d0f814cd752189256a98724e755f1266c423] libgweather: rename from gnome3.libgweather
# possible first bad commit: [93a6f4414cab403362c3c6c2e47058367f013160] geocode-glib: rename from gnome3.geocode-glib
# possible first bad commit: [7ca5ec11b0333b74f0dbb13518953b8f830ce0bd] libgee: rename from gnome3.libgee
# possible first bad commit: [df89d4ce4100413e873ae05efae0b174ede83a6f] libpeas: rename from gnome3.libpeas
# possible first bad commit: [1ba8575f9aacb118467ec20ba34135ce764e6ca6] libcroco: rename from gnome3.libcroco
# possible first bad commit: [878d289c6ff4d87e344d8ee3481ded0e8d110bb7] libgepub: rename from gnome3.libgepub
# possible first bad commit: [d6ab3a534fc7ee156c5d457acbb122ea81d8ce2a] libgdata: rename from gnome3.libgdata
# possible first bad commit: [5f77bef30b0ce4d43c3a83ae8cca34612965b347] libgxps: rename from gnome3.libgxps
# possible first bad commit: [ec7423fdc3518689ec84c3a2cb2686cf722c891c] Merge pull request #52840 from jtojnar/pygobject-3.30.4
# possible first bad commit: [c45e9d0fac5158d90f8c951a2899755181e97dc7] Merge branch 'master' into staging
# possible first bad commit: [4c5a5dc6270d0552f71937d5d73cc36a7f3a2326] Merge pull request #52715 from jtojnar/poppler-0.72
# possible first bad commit: [d406ea6d8e53543d3c8bd9d0c951062dc0aca724] Merge pull request #52772 from jtojnar/mesa-noglu-fix
# possible first bad commit: [ff22d90308d404dede8319fa6e22502ea058d3aa] mesa_noglu: fix build
# possible first bad commit: [192f4171d8a9cb7f2e675b4b96f16770bcf2bd15] llvm: allow passing arbitrary targets
# possible first bad commit: [ef935fa1016ba6209a8882f4ccd776c5272a4359] Merge branch 'master' into staging
# possible first bad commit: [d5d15828b51a7d4fd7eee82c6e9a1b261aa49115] Merge pull request #52749 from jtojnar/gtk-update
# possible first bad commit: [7c094545c551ea3ee30b466771bd6a72875d2748] Merge pull request #52672 from Mic92/coreutils-fixes
# possible first bad commit: [0e7376f9a293ceeab9e8f51c2e24ac313761c897] Merge pull request #52708 from jtojnar/vala-up
# possible first bad commit: [0a35c5cc8ca13ea185d9092db641da7fb1aed05c] coreutils: fix unprivileged sandbox build
# possible first bad commit: [903e0de62cfbbdead65ab8c29191f791022d94e8] python3.pkgs.pygobject3: 3.30.2 → 3.30.4
# possible first bad commit: [1b146a8c6f55b23981c3817d8346f95bb3a799fe] treewide: remove paxutils from stdenv
# possible first bad commit: [0a2efa121d7b3a291baa04c0abcd8e7d1c7a419f] Merge pull request #52599 from lopsided98/libpfm-cross
# possible first bad commit: [8032edf6af80e6fb435757f81c262127aaf0fa21] libpfm: use placeholder for PREFIX
# possible first bad commit: [b4c56f90ac259afb2e77784485308629438f1118] iana-etc: 20180905 -> 20181219
# possible first bad commit: [2972f871151e1fcad066bfd1a79831ed18392a48] Merge pull request #52573 from dtzWill/fix/cups-patches
# possible first bad commit: [ec040d9b2206e60e1dc86dbfab3b1942490f3c48] cups: drop patches
# possible first bad commit: [8fcabc9ee66dc0a7f17c647667fc47155383ec9b] Merge pull request #52568 from Mic92/pypy-fix
# possible first bad commit: [2dd13d4ba0fb22bf5b6e86ddcb916075e070a455] nixos/glusterfs: remove unused PYTHONPATH
# possible first bad commit: [855777ad22e056557d8e8a8c71aebb156f21a711] wrap-python: fix pypy site-packages path
# possible first bad commit: [cc30e486246c5e399d812e87e7f6c2fc38760d74] Merge pull request #52481 from Mic92/python37-cross
# possible first bad commit: [07a6bc6ab21a9708ff6bd684aa9f9a0375d32f6b] x265: fix build on ARM
# possible first bad commit: [425112151db3b05fec01e86cb10c90b4037e9367] darwin: remove missing symbols
# possible first bad commit: [ce7a6c5217b258d3bfa9ab5d3341b8dcf7becafd] zeromq: 4.2.5 -> 4.3.0
# possible first bad commit: [0faa9008d50c5994cda0300b9be934e262d50f0f] fluidsynth: 2.0.1 -> 2.0.2
# possible first bad commit: [b2e71e942d852943d010e5174320323b57d9357e] Merge pull request #51754 from r-ryantm/auto-update/v4l-utils
# possible first bad commit: [92840ab94441ae8a2850890926663486cabae58b] Merge pull request #51600 from eburimu/fix/cross-extlinux-conf-builder
# possible first bad commit: [87d993f64182afd56010e8cee24a11a82b08ea1d] fix update-python-libraries
# possible first bad commit: [ee9bfb40b0e8ed24480c07fdcf49337fbac5c41a] python: scipy: 1.1.0 -> 1.2.0
# possible first bad commit: [61e9fc2e52db45960d0d341b6264818a8a2f2189] cups: 2.2.9 -> 2.2.10
# possible first bad commit: [bf174887e53ebe85cdfba2cd404fb0d47c8586da] cups: 2.2.6 -> 2.2.9
# possible first bad commit: [c30247407706ba2ee4fade67c1055eef1148c1d0] binutils: remove dtneeded.patch
# possible first bad commit: [5a8660bd29f0cd327cc27da186e234ddb03a02e3] curl: 7.62.0 -> 7.63.0
# possible first bad commit: [fdfb809a9b7ab0b2896682d90b38d8a1489804d7] unbound: 1.8.1 -> 1.8.3
# possible first bad commit: [8e811ec295424649bd7fca81ec136e2d28bf8230] qt5: 5.11 -> 5.12
# possible first bad commit: [19f303a1447fbca039c070a5a42604d0ae6f791d] gnupg: 2.2.11 -> 2.2.12
# possible first bad commit: [587d8516804387dd7d18464371e343b36a7aa08d] libassuan: 2.5.1 -> 2.5.2
# possible first bad commit: [6dbaee85089501d0944580db3b298701e5560a07] Merge pull request #52276 from r-ryantm/auto-update/jansson
# possible first bad commit: [15bd1279495fa9e6824c3e6c8245b394d61b3454] harfbuzz: 2.1.0 -> 2.2.0
# possible first bad commit: [e97dd0788626d4654c1224a434ddbf435472a36f] eigen: 3.3.5 -> 3.3.7
# possible first bad commit: [bf49bfc81b67c7daf680ff911e13c9222ed0207c] mesa: 18.2.6 -> 18.3.1
# possible first bad commit: [9ab61ab8e2c5b7a40f2f0f8a044e6c8d15d10158] Merge staging-next into staging
# possible first bad commit: [db0211c6bc16827a7bcc23f807c6b3703b1452a5] Merge pull request #52487 from dtzWill/update/libinput-1.12.4
# possible first bad commit: [cbf9402574a51b27b64a2fc1c731b0df6ee7f464] libcap: 2.25 -> 2.26
# possible first bad commit: [f5b9c469efa0881f2b087183bd3455dffbfacfe2] Merge pull request #52100 from volth/make-perl-pathd
# possible first bad commit: [fed7914539d6afaae6bb6f18197d060a74944173] Merge branch 'staging' into make-perl-pathd
# possible first bad commit: [1148ce1b601fd0e64088458014cecd08bc2b8e1e] Merge pull request #52062 from volth/perl526-drop
# possible first bad commit: [59ec6b559d0af8ab790f533cc206363ebb34cf84] Merge pull request #52256 from matthewbauer/52148-fix
# possible first bad commit: [c6aaeb3cc1b0ff202f2aa0236f120df7d3a533f6] Merge pull request #52254 from matthewbauer/47886-fix
# possible first bad commit: [d1dfc9218744bbd0fe961ffcb96c3e638d55cf7b] Merge pull request #47678 from matthewbauer/landmarks
# possible first bad commit: [435565d58d12dc04a917329a0008c104808789c0] libinput: 1.12.3 -> 1.12.4
# possible first bad commit: [14b2dcea8f62b8992d9fc7c74f5b9b62a989affb] python37: fix cross-compilation
# possible first bad commit: [fcce28f1af9e89cbce9d0c32899af25240c1d751] docs: Small change to Rust guide to be more cross friendly
# possible first bad commit: [84557733f772f60db1d8a48a5aaeeca9513d56f7] rust: Remove unused `buildRustPackage` from binaryBuild.nix
# possible first bad commit: [515a0f53e4f1cb13357e1e7681db02122547cff5] Merge pull request #52049 from ben0x539/go1.11.3
# possible first bad commit: [e6f7f2928f668262577125290dc90ad8df12e724] darwin: 10.11 → 10.12
# possible first bad commit: [7a3cf0fbca367538dc580aee0d5a26c7ee67097d] libssh: 0.8.4 -> 0.8.5
# possible first bad commit: [a94a32105703501d7747e850b8e7c4d6af0e5df0] Merge pull request #52378 from alyssais/nss
# possible first bad commit: [5dac5e1f9906cd241efd20a277b2ff80de84e87e] Merge pull request #52068 from jtojnar/libglib2-0.27
# possible first bad commit: [3c0edcbb4575e3bf18b9781a35d5cea86063161b] Merge pull request #52224 from r-ryantm/auto-update/libwacom
# possible first bad commit: [cc506381761d84bd0047cabba7151ad516fa8a32] libgit2: 0.26.6 → 0.27.7
# possible first bad commit: [976cf1498397a5f7af8a30aa4106568fc5b3cf5d] gitg: fix build with latest libgitg2-glib
# possible first bad commit: [472b70af810b20d797371a362c54a5388c188a4c] libgit2-glib: 0.26.4 → 0.27.7
# possible first bad commit: [4c40adceb983a17e1c94376a5a9000c6e4395c25] libgit2-glib: move to top-level
# possible first bad commit: [aead6e12f96a76a2c1c6b64ba81b18d647e6e3d0] Merge remote-tracking branch 'upstream/master' into staging
# possible first bad commit: [4027966602c1d3bfac7091e390c2cf678115d59f] dejagnu: 1.6.1 -> 1.6.2
# possible first bad commit: [fdc6caf14497fab306b09c794adce6582c128d21] nss: 3.40.1 -> 3.41
# possible first bad commit: [ba5cba0b0da4e3a5e89dd302b289fcf0ca7e0ae3] Merge pull request #51893 from Mic92/cross-fixes-2
# possible first bad commit: [a51ea85fa503da8050764bfea4a2dd16cff2237b] Merge pull request #51687 from dtzWill/update/libgpgerror-1.33
# possible first bad commit: [adcf4aa5241f8dc37195d9bcbce27a80b913a512] lldb: use provided INSTALL_NAME_DIR
# possible first bad commit: [1d6b0eb7dd7264eec2b3527187280fbe23352be0] lldb: add cf-private on darwin
# possible first bad commit: [0a996c8ef31eb5ffb55d24dc4703fe0fe29589ff] darwin: use llvm’s dsymutil instead of dummy version
# possible first bad commit: [ce2d980be8f146d88fda3037cd0b476ad2014ed5] go: 1.11.2 -> 1.11.4
# possible first bad commit: [3cb3a24ce96cf08106329954427d589dca6b3e00] go_1_10: 1.10.3 -> 1.10.7
# possible first bad commit: [ddd0570617c5ec408edd272fd7cbc757f6d5d2be] Merge pull request #52014 from hedning/fix-darwin-valgrind
# possible first bad commit: [1d7317e2d5e03c217601d707dec5675acf7ac4b9] Merge pull request #52204 from r-ryantm/auto-update/libatomic_ops
# possible first bad commit: [e022e80989de895d9ab86bd57a60178eed9a31f2] libatomic_ops: 7.6.6 -> 7.6.8
# possible first bad commit: [bb9557eb7ca623ac9c12bae1fe4f95c9e290d27d] lib.makePerlPath -> perlPackages.makePerlPath
# possible first bad commit: [6f78e300a1d27baa5a4fd05a5cb17e95b422b1c1] Merge pull request #51881 from matthewbauer/static-fixes
# possible first bad commit: [921d046537f6d7f0fc0db07b7aa46be7e9df030b] git: wrap git-credential-netrc to set PERL5LIB (#50992)
# possible first bad commit: [a6d4a0c53c88bf47482b17665fe2675f4cc82bb2] valgrind: fix build on darwin
# possible first bad commit: [4ccba8b26d97b9352098c96928e58fd9ba0d8027] Merge pull request #52031 from Mic92/cross-llvm
# possible first bad commit: [e84bd8db9f6ebacd46e21009e40c0a402930dc5b] llvm_7: fix cross-compilation
# possible first bad commit: [fd463810ae7a453b4cccea44d3076e2cfadd00c7] llvm_6: fix cross-compilation
# possible first bad commit: [f17dd04f12a6eccdf613968efca38cfd0edfd2c0] extlinux-conf: fix cross compilation
# possible first bad commit: [73d537672db04cb0273842f8adf9164a73450f57] xcbuild: set -Wno-error
```
