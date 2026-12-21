From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: ocamlPackages.pgocaml
Date: Mon, 21 Dec 2026 12:57:26 +0000
Message-ID: <605513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605513
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

e6e0e7c8440fe58e96cdd9160e46593d1e537a0c

### Introduction

Building **ocamlPackages.pgocaml** multiple times does not yield bit-by-bit identical
results, complicating the detection of Continuous Integration (CI) breaches. For
more information on this issue, visit [reproducible-builds.org](https://reproducible-builds.org/).

Fixing bit-by-bit reproducibility also has additional advantages, such as
avoiding hard-to-reproduce bugs, making content-addressed storage more effective
and reducing rebuilds in such systems.

### Steps to reproduce

### 1. Build the package

This step will build the package. Specific arguments are passed to the command
to keep the build artifacts so we can compare them in case of differences.

Execute the following command:
```
nix-build '<nixpkgs>' -A ocamlPackages.pgocaml && nix-build '<nixpkgs>' -A ocamlPackages.pgocaml --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#ocamlPackages.pgocaml && nix build nixpkgs#ocamlPackages.pgocaml --rebuild --keep-failed
```
### 2. Compare the build artifacts

If the previous command completes successfully, no differences were found and
there's nothing to do, builds are reproducible.
If it terminates with the error message `error: derivation '<X>' may not be
deterministic: output '<Y>' differs from '<Z>'`, use `diffoscope` to investigate
the discrepancies between the two build outputs. You may need to add the
`--exclude-directory-metadata recursive` option to ignore files and directories
metadata (*e.g. timestamp*) differences.
```
nix run nixpkgs#diffoscopeMinimal -- --exclude-directory-metadata recursive <Y> <Z>
```
### 3. Examine the build log

To examine the build log, use:
```
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A ocamlPackages.pgocaml)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#ocamlPackages.pgocaml)
```
### Diffoscope log
```console
--- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev
+++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check
│   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib
├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib
│ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml
│ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml
│ │ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml/5.5.2
│ │ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml/5.5.2
│ │ │ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml/5.5.2/site-lib
│ │ │ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml/5.5.2/site-lib
│ │ │ │ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml/5.5.2/site-lib/pgocaml
│ │ │ │ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml/5.5.2/site-lib/pgocaml
│ │ │ │ │ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml/5.5.2/site-lib/pgocaml/PGOCaml.a
│ │ │ │ │ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml/5.5.2/site-lib/pgocaml/PGOCaml.a
│ │ │ │ │ │ ├── pGOCaml_config.o
│ │ │ │ │ │ │ ├── strings --all --bytes=8 {}
│ │ │ │ │ │ │ │ @@ -1,8 +1,8 @@
│ │ │ │ │ │ │ │ +/build/build_1673b6_dune
│ │ │ │ │ │ │ │ -/build/build_b399f1_dune
│ │ │ │ │ │ │ │  postgres
│ │ │ │ │ │ │ │  caml_negf_mask
│ │ │ │ │ │ │ │  caml_absf_mask
│ │ │ │ │ │ │ │  camlPGOCaml_config.data_begin
│ │ │ │ │ │ │ │  camlPGOCaml_config.code_begin
│ │ │ │ │ │ │ │  camlPGOCaml_config
│ │ │ │ │ │ │ │  camlPGOCaml_config.gc_roots
│ │ │ │ │ │ │ ├── readelf --wide --decompress --hex-dump=.data {}
│ │ │ │ │ │ │ │ @@ -2,14 +2,14 @@
│ │ │ │ │ │ │ │  Hex dump of section '.data':
│ │ │ │ │ │ │ │   NOTE: This section has relocations against it, but these have NOT been applied to this dump.
│ │ │ │ │ │ │ │    0x00000000 00170000 00000000 01000000 00000000 ................
│ │ │ │ │ │ │ │    0x00000010 01000000 00000000 01000000 00000000 ................
│ │ │ │ │ │ │ │    0x00000020 01000000 00000000 01000000 00000000 ................
│ │ │ │ │ │ │ │    0x00000030 00000000 00000000 00000000 00000000 ................
│ │ │ │ │ │ │ │    0x00000040 fc130000 00000000 2f627569 6c642f62 ......../build/b
│ │ │ │ │ │ │ │ +  0x00000050 75696c64 5f313637 3362365f 64756e65 uild_1673b6_dune
│ │ │ │ │ │ │ │ -  0x00000050 75696c64 5f623339 3966315f 64756e65 uild_b399f1_dune
│ │ │ │ │ │ │ │    0x00000060 00000000 00000007 fc070000 00000000 ................
│ │ │ │ │ │ │ │    0x00000070 00000000 00000007 fc0b0000 00000000 ................
│ │ │ │ │ │ │ │    0x00000080 706f7374 67726573 00000000 00000007 postgres........
│ │ │ │ │ │ │ │    0x00000090 00000000 00000000 00000000 00000000 ................
│ │ │ │ │ │ │ │    0x000000a0 00000000 00000000                   ........
│ │ │ │ │ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml/5.5.2/site-lib/pgocaml/PGOCaml.cma
│ │ │ │ │ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml/5.5.2/site-lib/pgocaml/PGOCaml.cma
│ │ │ │ │ │ @@ -31681,15 +31681,15 @@
│ │ │ │ │ │  0007bc00: 6174 4261 7369 6373 9030 f9cf faf0 8a26  atBasics.0.....&
│ │ │ │ │ │  0007bc10: afd0 f40a 6789 c22e 729d 40a0 046f a004  ....g...r.@..o..
│ │ │ │ │ │  0007bc20: 58a0 0469 a004 5ea0 0444 4040 4001 14b4  X..i..^..D@@@...
│ │ │ │ │ │  0007bc30: 0200 00c1 9ca0 0800 002b 002e 5047 4f43  .........+..PGOC
│ │ │ │ │ │  0007bc40: 616d 6c5f 636f 6e66 6967 0200 00d6 5000  aml_config....P.
│ │ │ │ │ │  0007bc50: 5ca0 a090 2870 6f73 7467 7265 734c a0a0  \...(postgresL..
│ │ │ │ │ │  0007bc60: 9020 54a0 a090 382f 6275 696c 642f 6275  . T...8/build/bu
│ │ │ │ │ │ +0007bc70: 696c 645f 3136 3733 6236 5f64 756e 655c  ild_1673b6_dune\
│ │ │ │ │ │ -0007bc70: 696c 645f 6233 3939 6631 5f64 756e 655c  ild_b399f1_dune\
│ │ │ │ │ │  0007bc80: a0a0 9304 1000 5840 a0a0 2653 7464 6c69  ......X@..&Stdli
│ │ │ │ │ │  0007bc90: 6290 3042 a1ed bc6b c6db bcc6 b5a3 283a  b.0B...k......(:
│ │ │ │ │ │  0007bca0: b7ea cea0 a004 1790 302e 4d56 b11a 7b03  ........0.MV..{.
│ │ │ │ │ │  0007bcb0: 4186 a890 8dbd 4a64 2aa0 a038 4361 6d6c  A.....Jd*..8Caml
│ │ │ │ │ │  0007bcc0: 696e 7465 726e 616c 466f 726d 6174 4261  internalFormatBa
│ │ │ │ │ │  0007bcd0: 7369 6373 9030 f9cf faf0 8a26 afd0 f40a  sics.0.....&....
│ │ │ │ │ │  0007bce0: 6789 c22e 729d 4040 4040 0200 00d6 ac01  g...r.@@@@......
│ │ │ │ │ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml/5.5.2/site-lib/pgocaml/PGOCaml.cmxa
│ │ │ │ │ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml/5.5.2/site-lib/pgocaml/PGOCaml.cmxa
│ │ │ │ │ │ @@ -40,16 +40,16 @@
│ │ │ │ │ │  00000270: 40a0 a026 5374 646c 6962 9030 42a1 edbc  @..&Stdlib.0B...
│ │ │ │ │ │  00000280: 6bc6 dbbc c6b5 a328 3ab7 eace a0a0 2e50  k......(:......P
│ │ │ │ │ │  00000290: 474f 4361 6d6c 5f63 6f6e 6669 6790 302e  GOCaml_config.0.
│ │ │ │ │ │  000002a0: 4d56 b11a 7b03 4186 a890 8dbd 4a64 2aa0  MV..{.A.....Jd*.
│ │ │ │ │ │  000002b0: a038 4361 6d6c 696e 7465 726e 616c 466f  .8CamlinternalFo
│ │ │ │ │ │  000002c0: 726d 6174 4261 7369 6373 9030 f9cf faf0  rmatBasics.0....
│ │ │ │ │ │  000002d0: 8a26 afd0 f40a 6789 c22e 729d 4040 4040  .&....g...r.@@@@
│ │ │ │ │ │ +000002e0: 4004 1640 4040 30e4 1230 9cac 45c7 a717  @..@@@0..0..E...
│ │ │ │ │ │ +000002f0: 5bb9 15ff d306 e9a0 a008 0000 3300 2f50  [...........3./P
│ │ │ │ │ │ -000002e0: 4004 1640 4040 30cf 3605 971c fbaf 28e8  @..@@@0.6.....(.
│ │ │ │ │ │ -000002f0: 5d60 5838 120c 7ba0 a008 0000 3300 2f50  ]`X8..{.....3./P
│ │ │ │ │ │  00000300: 474f 4361 6d6c 5f67 656e 6572 6963 0401  GOCaml_generic..
│ │ │ │ │ │  00000310: a004 0240 a0a0 2455 6e69 7890 304f e9ff  ...@..$Unix.0O..
│ │ │ │ │ │  00000320: db33 219a 1969 075a 57ee 18a2 e5a0 a026  .3!..i.ZW......&
│ │ │ │ │ │  00000330: 5374 7265 616d 9030 5a2b 1d3e e75f 9efe  Stream.0Z+.>._..
│ │ │ │ │ │  00000340: 4230 420d 4164 1874 a0a0 2d53 7464 6c69  B0B.Ad.t..-Stdli
│ │ │ │ │ │  00000350: 625f 5f55 6368 6172 9030 4e6f 3ef6 71d5  b__Uchar.0No>.q.
│ │ │ │ │ │  00000360: 97aa 6337 b158 f02f f33e a0a0 2b53 7464  ..c7.X./.>..+Std
│ │ │ │ │ │ @@ -334,16 +334,16 @@
│ │ │ │ │ │  000014d0: 898e a4e0 9f84 a973 fa3d a0a0 3953 6578  .......s.=..9Sex
│ │ │ │ │ │  000014e0: 706c 6962 305f 5f53 6578 705f 636f 6e76  plib0__Sexp_conv
│ │ │ │ │ │  000014f0: 5f65 7272 6f72 9030 6606 5dd1 1aa6 4a31  _error.0f.]...J1
│ │ │ │ │ │  00001500: 6e8e a7af 94b0 a320 a0a0 2752 7265 7375  n...... ..'Rresu
│ │ │ │ │ │  00001510: 6c74 9030 1611 38b0 d3d1 8896 749e 1b42  lt.0..8.....t..B
│ │ │ │ │ │  00001520: 0d76 99c1 a0a0 2252 6590 30c5 20e1 9111  .v...."Re.0. ...
│ │ │ │ │ │  00001530: 0879 07f7 ea90 0713 294d dca0 a02e 5047  .y......)M....PG
│ │ │ │ │ │ +00001540: 4f43 616d 6c5f 636f 6e66 6967 9030 e412  OCaml_config.0..
│ │ │ │ │ │ +00001550: 309c ac45 c7a7 175b b915 ffd3 06e9 a0a0  0..E...[........
│ │ │ │ │ │ -00001540: 4f43 616d 6c5f 636f 6e66 6967 9030 cf36  OCaml_config.0.6
│ │ │ │ │ │ -00001550: 0597 1cfb af28 e85d 6058 3812 0c7b a0a0  .....(.]`X8..{..
│ │ │ │ │ │  00001560: 2b50 474f 4361 6d6c 5f61 7578 9030 2c25  +PGOCaml_aux.0,%
│ │ │ │ │ │  00001570: f232 d053 d78c 13ab 83f0 9888 20b5 a0a0  .2.S........ ...
│ │ │ │ │ │  00001580: 2348 6578 9030 cf0a 561b d653 687a f633  #Hex.0..V..Shz.3
│ │ │ │ │ │  00001590: 2058 d432 494c a0a0 2343 7376 9030 89a6   X.2IL..#Csv.0..
│ │ │ │ │ │  000015a0: 225e a269 9451 f246 97b7 b4b7 6908 a0a0  "^.i.Q.F....i...
│ │ │ │ │ │  000015b0: 3643 616c 656e 6461 724c 6962 5f5f 5469  6CalendarLib__Ti
│ │ │ │ │ │  000015c0: 6d65 5f5a 6f6e 6590 3009 4a0e a24e f77c  me_Zone.0.J..N.|
│ │ │ │ │ │ @@ -351,16 +351,16 @@
│ │ │ │ │ │  000015e0: 6e64 6172 4c69 625f 5f50 7269 6e74 6572  ndarLib__Printer
│ │ │ │ │ │  000015f0: 9030 2335 d74e db8d f5e2 0314 482d 1130  .0#5.N......H-.0
│ │ │ │ │ │  00001600: c208 a0a0 3543 616c 656e 6461 724c 6962  ....5CalendarLib
│ │ │ │ │ │  00001610: 5f5f 4361 6c65 6e64 6172 9030 7e48 3233  __Calendar.0~H23
│ │ │ │ │ │  00001620: 1bf6 ab95 5786 2830 c3f7 3089 40a0 00f9  ....W.(0..0.@...
│ │ │ │ │ │  00001630: a047 a043 a046 a045 a048 a044 a000 fea0  .G.C.F.E.H.D....
│ │ │ │ │ │  00001640: 4240 a047 a044 a046 a045 a043 a042 4040  B@.G.D.F.E.C.B@@
│ │ │ │ │ │ +00001650: 0502 dd40 4040 306e c7de 7d81 d61b 9d3c  ...@@@0n..}....<
│ │ │ │ │ │ +00001660: c2b2 cf3c 1cab dda0 a008 0000 3300 2750  ...<........3.'P
│ │ │ │ │ │ -00001650: 0502 dd40 4040 3027 c29a 9ae0 37c1 0b36  ...@@@0'....7..6
│ │ │ │ │ │ -00001660: 7ec2 9546 24aa 34a0 a008 0000 3300 2750  ~..F$.4.....3.'P
│ │ │ │ │ │  00001670: 474f 4361 6d6c 0401 a004 0240 a0a0 2455  GOCaml.....@..$U
│ │ │ │ │ │  00001680: 6e69 7890 304f e9ff db33 219a 1969 075a  nix.0O...3!..i.Z
│ │ │ │ │ │  00001690: 57ee 18a2 e5a0 a02d 5374 646c 6962 5f5f  W......-Stdlib__
│ │ │ │ │ │  000016a0: 5563 6861 7290 304e 6f3e f671 d597 aa63  Uchar.0No>.q...c
│ │ │ │ │ │  000016b0: 37b1 58f0 2ff3 3ea0 a02b 5374 646c 6962  7.X./.>..+Stdlib
│ │ │ │ │ │  000016c0: 5f5f 5379 7390 30a0 c2a0 afb5 4b2a 715c  __Sys.0.....K*q\
│ │ │ │ │ │  000016d0: 5674 562b b1cb a8a0 a02b 5374 646c 6962  VtV+.....+Stdlib
│ │ │ │ │ │ @@ -425,11 +425,11 @@
│ │ │ │ │ │  00001a80: 3070 0429 fd48 6fc2 0739 bef6 97dc 7b51  0p.).Ho..9....{Q
│ │ │ │ │ │  00001a90: b1a0 a02b 4361 6c65 6e64 6172 4c69 6290  ...+CalendarLib.
│ │ │ │ │ │  00001aa0: 30e3 851a d7e4 f925 45dc 38e7 53d9 36f6  0......%E.8.S.6.
│ │ │ │ │ │  00001ab0: d140 a0a0 2455 6e69 7890 3033 df42 1333  .@..$Unix.03.B.3
│ │ │ │ │ │  00001ac0: 495c 65be 1909 64e4 221c 30a0 a026 5374  I\e...d.".0..&St
│ │ │ │ │ │  00001ad0: 646c 6962 9030 a305 38e9 a888 72d3 e5a6  dlib.0..8...r...
│ │ │ │ │ │  00001ae0: 4b55 aded cdf8 a0a0 2f50 474f 4361 6d6c  KU....../PGOCaml
│ │ │ │ │ │ +00001af0: 5f67 656e 6572 6963 9030 6ec7 de7d 81d6  _generic.0n..}..
│ │ │ │ │ │ +00001b00: 1b9d 3cc2 b2cf 3c1c abdd 40a0 4240 4040  ..<...<...@.B@@@
│ │ │ │ │ │ +00001b10: 0503 8940 4040 300d 0c17 7b69 1607 ce25  ...@@@0...{i...%
│ │ │ │ │ │ +00001b20: 67ba 719b 6700 2340 4040                 g.q.g.#@@@
│ │ │ │ │ │ -00001af0: 5f67 656e 6572 6963 9030 27c2 9a9a e037  _generic.0'....7
│ │ │ │ │ │ -00001b00: c10b 367e c295 4624 aa34 40a0 4240 4040  ..6~..F$.4@.B@@@
│ │ │ │ │ │ -00001b10: 0503 8940 4040 301c 8893 ba7c 7ac4 be3b  ...@@@0....|z..;
│ │ │ │ │ │ -00001b20: 9a82 7d08 306a 5340 4040                 ..}.0jS@@@
│ │ │ │ │ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml/5.5.2/site-lib/pgocaml/PGOCaml.cmxs
│ │ │ │ │ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml/5.5.2/site-lib/pgocaml/PGOCaml.cmxs
│ │ │ │ │ │ ├── strings --all --bytes=8 {}
│ │ │ │ │ │ │ @@ -602,15 +602,15 @@
│ │ │ │ │ │ │  .Stdlib__String
│ │ │ │ │ │ │  ,Stdlib__List
│ │ │ │ │ │ │  -Stdlib__Bytes
│ │ │ │ │ │ │  .Stdlib__Buffer
│ │ │ │ │ │ │  .PGOCaml_config0
│ │ │ │ │ │ │  .PGOCaml_config
│ │ │ │ │ │ │  8CamlinternalFormatBasics
│ │ │ │ │ │ │ +/PGOCaml_generic0n
│ │ │ │ │ │ │ -/PGOCaml_generic0'
│ │ │ │ │ │ │  -Stdlib__Uchar
│ │ │ │ │ │ │  +Stdlib__Sys
│ │ │ │ │ │ │  K*q\VtV+
│ │ │ │ │ │ │  4Stdlib__StringLabels
│ │ │ │ │ │ │  .Stdlib__String
│ │ │ │ │ │ │  1Stdlib__StdLabels
│ │ │ │ │ │ │  +Stdlib__Set
│ │ │ │ │ │ │ @@ -774,15 +774,15 @@
│ │ │ │ │ │ │  PGOCaml_aux.List.iteri.loop
│ │ │ │ │ │ │  PGOCaml_aux.List.mapi.loop
│ │ │ │ │ │ │  PGOCaml_aux.String.init
│ │ │ │ │ │ │  Stdlib__List.length_aux
│ │ │ │ │ │ │  PGOCaml_aux.String.implode
│ │ │ │ │ │ │  Stdlib__List.length
│ │ │ │ │ │ │  PGOCaml_aux.String.fold_left.loop
│ │ │ │ │ │ │ +/build/build_1673b6_dune
│ │ │ │ │ │ │ -/build/build_b399f1_dune
│ │ │ │ │ │ │  postgres
│ │ │ │ │ │ │  unknown(
│ │ │ │ │ │ │  ReadyForQuery %s
│ │ │ │ │ │ │  ReadyForQuery 
│ │ │ │ │ │ │  ParameterStatus %S, %S
│ │ │ │ │ │ │  ParameterStatus 
│ │ │ │ │ │ │  interval_of_string: bad interval:
│ │ │ │ │ │ ├── readelf --wide --decompress --hex-dump=.data {}
│ │ │ │ │ │ │ @@ -34,25 +34,25 @@
│ │ │ │ │ │ │    0x000351f0 2f7df4da a0a02d53 74646c69 625f5f42 /}....-Stdlib__B
│ │ │ │ │ │ │    0x00035200 79746573 9030232a eed33981 6f23cd4f ytes.0#*..9.o#.O
│ │ │ │ │ │ │    0x00035210 745166b5 c49ba0a0 2e537464 6c69625f tQf......Stdlib_
│ │ │ │ │ │ │    0x00035220 5f427566 66657290 306700e4 2391e85c _Buffer.0g..#..\
│ │ │ │ │ │ │    0x00035230 2d48cb2d ca47a935 c2a0a026 5374646c -H.-.G.5...&Stdl
│ │ │ │ │ │ │    0x00035240 69629030 a30538e9 a88872d3 e5a64b55 ib.0..8...r...KU
│ │ │ │ │ │ │    0x00035250 adedcdf8 40a0044e 40a0d02e 50474f43 ....@..N@...PGOC
│ │ │ │ │ │ │ +  0x00035260 616d6c5f 636f6e66 696730e4 12309cac aml_config0..0..
│ │ │ │ │ │ │ +  0x00035270 45c7a717 5bb915ff d306e9a0 a0265374 E...[........&St
│ │ │ │ │ │ │ -  0x00035260 616d6c5f 636f6e66 696730cf 3605971c aml_config0.6...
│ │ │ │ │ │ │ -  0x00035270 fbaf28e8 5d605838 120c7ba0 a0265374 ..(.]`X8..{..&St
│ │ │ │ │ │ │    0x00035280 646c6962 903042a1 edbc6bc6 dbbcc6b5 dlib.0B...k.....
│ │ │ │ │ │ │    0x00035290 a3283ab7 eacea0a0 2e50474f 43616d6c .(:......PGOCaml
│ │ │ │ │ │ │    0x000352a0 5f636f6e 66696790 302e4d56 b11a7b03 _config.0.MV..{.
│ │ │ │ │ │ │    0x000352b0 4186a890 8dbd4a64 2aa0a038 43616d6c A.....Jd*..8Caml
│ │ │ │ │ │ │    0x000352c0 696e7465 726e616c 466f726d 61744261 internalFormatBa
│ │ │ │ │ │ │    0x000352d0 73696373 9030f9cf faf08a26 afd0f40a sics.0.....&....
│ │ │ │ │ │ │    0x000352e0 6789c22e 729d4040 a0041240 a0d02f50 g...r.@@...@../P
│ │ │ │ │ │ │ +  0x000352f0 474f4361 6d6c5f67 656e6572 6963306e GOCaml_generic0n
│ │ │ │ │ │ │ +  0x00035300 c7de7d81 d61b9d3c c2b2cf3c 1cabdda0 ..}....<...<....
│ │ │ │ │ │ │ -  0x000352f0 474f4361 6d6c5f67 656e6572 69633027 GOCaml_generic0'
│ │ │ │ │ │ │ -  0x00035300 c29a9ae0 37c10b36 7ec29546 24aa34a0 ....7..6~..F$.4.
│ │ │ │ │ │ │    0x00035310 a024556e 69789030 4fe9ffdb 33219a19 .$Unix.0O...3!..
│ │ │ │ │ │ │    0x00035320 69075a57 ee18a2e5 a0a02653 74726561 i.ZW......&Strea
│ │ │ │ │ │ │    0x00035330 6d90305a 2b1d3ee7 5f9efe42 30420d41 m.0Z+.>._..B0B.A
│ │ │ │ │ │ │    0x00035340 641874a0 a02d5374 646c6962 5f5f5563 d.t..-Stdlib__Uc
│ │ │ │ │ │ │    0x00035350 68617290 304e6f3e f671d597 aa6337b1 har.0No>.q...c7.
│ │ │ │ │ │ │    0x00035360 58f02ff3 3ea0a02b 5374646c 69625f5f X./.>..+Stdlib__
│ │ │ │ │ │ │    0x00035370 53797390 30a0c2a0 afb54b2a 715c5674 Sys.0.....K*q\Vt
│ │ │ │ │ │ │ @@ -336,31 +336,31 @@
│ │ │ │ │ │ │    0x000364d0 84a973fa 3da0a039 53657870 6c696230 ..s.=..9Sexplib0
│ │ │ │ │ │ │    0x000364e0 5f5f5365 78705f63 6f6e765f 6572726f __Sexp_conv_erro
│ │ │ │ │ │ │    0x000364f0 72903066 065dd11a a64a316e 8ea7af94 r.0f.]...J1n....
│ │ │ │ │ │ │    0x00036500 b0a320a0 a0275272 6573756c 74903016 .. ..'Rresult.0.
│ │ │ │ │ │ │    0x00036510 1138b0d3 d1889674 9e1b420d 7699c1a0 .8.....t..B.v...
│ │ │ │ │ │ │    0x00036520 a0225265 9030c520 e1911108 7907f7ea ."Re.0. ....y...
│ │ │ │ │ │ │    0x00036530 90071329 4ddca0a0 2e50474f 43616d6c ...)M....PGOCaml
│ │ │ │ │ │ │ +  0x00036540 5f636f6e 66696790 30e41230 9cac45c7 _config.0..0..E.
│ │ │ │ │ │ │ +  0x00036550 a7175bb9 15ffd306 e9a0a02b 50474f43 ..[........+PGOC
│ │ │ │ │ │ │ -  0x00036540 5f636f6e 66696790 30cf3605 971cfbaf _config.0.6.....
│ │ │ │ │ │ │ -  0x00036550 28e85d60 5838120c 7ba0a02b 50474f43 (.]`X8..{..+PGOC
│ │ │ │ │ │ │    0x00036560 616d6c5f 61757890 302c25f2 32d053d7 aml_aux.0,%.2.S.
│ │ │ │ │ │ │    0x00036570 8c13ab83 f0988820 b5a0a023 48657890 ....... ...#Hex.
│ │ │ │ │ │ │    0x00036580 30cf0a56 1bd65368 7af63320 58d43249 0..V..Shz.3 X.2I
│ │ │ │ │ │ │    0x00036590 4ca0a023 43737690 3089a622 5ea26994 L..#Csv.0.."^.i.
│ │ │ │ │ │ │    0x000365a0 51f24697 b7b4b769 08a0a036 43616c65 Q.F....i...6Cale
│ │ │ │ │ │ │    0x000365b0 6e646172 4c69625f 5f54696d 655f5a6f ndarLib__Time_Zo
│ │ │ │ │ │ │    0x000365c0 6e659030 094a0ea2 4ef77ccd 988d6789 ne.0.J..N.|...g.
│ │ │ │ │ │ │    0x000365d0 445bcb4f a0a03443 616c656e 6461724c D[.O..4CalendarL
│ │ │ │ │ │ │    0x000365e0 69625f5f 5072696e 74657290 302335d7 ib__Printer.0#5.
│ │ │ │ │ │ │    0x000365f0 4edb8df5 e2031448 2d1130c2 08a0a035 N......H-.0....5
│ │ │ │ │ │ │    0x00036600 43616c65 6e646172 4c69625f 5f43616c CalendarLib__Cal
│ │ │ │ │ │ │    0x00036610 656e6461 7290307e 4832331b f6ab9557 endar.0~H23....W
│ │ │ │ │ │ │    0x00036620 862830c3 f7308940 a00502b5 40a0d027 .(0..0.@....@..'
│ │ │ │ │ │ │ +  0x00036630 50474f43 616d6c30 0d0c177b 691607ce PGOCaml0...{i...
│ │ │ │ │ │ │ +  0x00036640 2567ba71 9b670023 a0a02455 6e697890 %g.q.g.#..$Unix.
│ │ │ │ │ │ │ -  0x00036630 50474f43 616d6c30 1c8893ba 7c7ac4be PGOCaml0....|z..
│ │ │ │ │ │ │ -  0x00036640 3b9a827d 08306a53 a0a02455 6e697890 ;..}.0jS..$Unix.
│ │ │ │ │ │ │    0x00036650 304fe9ff db33219a 1969075a 57ee18a2 0O...3!..i.ZW...
│ │ │ │ │ │ │    0x00036660 e5a0a02d 5374646c 69625f5f 55636861 ...-Stdlib__Ucha
│ │ │ │ │ │ │    0x00036670 7290304e 6f3ef671 d597aa63 37b158f0 r.0No>.q...c7.X.
│ │ │ │ │ │ │    0x00036680 2ff33ea0 a02b5374 646c6962 5f5f5379 /.>..+Stdlib__Sy
│ │ │ │ │ │ │    0x00036690 739030a0 c2a0afb5 4b2a715c 5674562b s.0.....K*q\VtV+
│ │ │ │ │ │ │    0x000366a0 b1cba8a0 a02b5374 646c6962 5f5f5365 .....+Stdlib__Se
│ │ │ │ │ │ │    0x000366b0 719030a2 4fb5d4bf b77dca87 13eee167 q.0.O....}.....g
│ │ │ │ │ │ │ @@ -424,16 +424,16 @@
│ │ │ │ │ │ │    0x00036a50 fd486fc2 0739bef6 97dc7b51 b1a0a02b .Ho..9....{Q...+
│ │ │ │ │ │ │    0x00036a60 43616c65 6e646172 4c696290 30e3851a CalendarLib.0...
│ │ │ │ │ │ │    0x00036a70 d7e4f925 45dc38e7 53d936f6 d140a0a0 ...%E.8.S.6..@..
│ │ │ │ │ │ │    0x00036a80 24556e69 78903033 df421333 495c65be $Unix.03.B.3I\e.
│ │ │ │ │ │ │    0x00036a90 190964e4 221c30a0 a0265374 646c6962 ..d.".0..&Stdlib
│ │ │ │ │ │ │    0x00036aa0 9030a305 38e9a888 72d3e5a6 4b55aded .0..8...r...KU..
│ │ │ │ │ │ │    0x00036ab0 cdf8a0a0 2f50474f 43616d6c 5f67656e ..../PGOCaml_gen
│ │ │ │ │ │ │ +  0x00036ac0 65726963 90306ec7 de7d81d6 1b9d3cc2 eric.0n..}....<.
│ │ │ │ │ │ │ +  0x00036ad0 b2cf3c1c abdd40a0 04a84040 00000003 ..<...@...@@....
│ │ │ │ │ │ │ -  0x00036ac0 65726963 903027c2 9a9ae037 c10b367e eric.0'....7..6~
│ │ │ │ │ │ │ -  0x00036ad0 c2954624 aa3440a0 04a84040 00000003 ..F$.4@...@@....
│ │ │ │ │ │ │    0x00036ae0 00000000 00000000 00000000 00000000 ................
│ │ │ │ │ │ │    0x00036af0 00000000 00000000 00000000 00000000 ................
│ │ │ │ │ │ │    0x00036b00 00000000 00000000 00000000 00000000 ................
│ │ │ │ │ │ │    0x00036b10 00000000 00000000 4f000000 00000000 ........O.......
│ │ │ │ │ │ │    0x00036b20 b88d0100 00000000 10000100 00000000 ................
│ │ │ │ │ │ │    0x00036b30 598d0100 00000000 18000100 08000000 Y...............
│ │ │ │ │ │ │    0x00036b40 4d8d0100 00000000 18000200 00000800 M...............
│ │ │ │ │ │ │ @@ -734,16 +734,16 @@
│ │ │ │ │ │ │    0x00037db0 b0feffff 50474f43 616d6c5f 6175782e ....PGOCaml_aux.
│ │ │ │ │ │ │    0x00037dc0 53747269 6e672e66 6f6c645f 6c656674 String.fold_left
│ │ │ │ │ │ │    0x00037dd0 2e6c6f6f 70000000 00170000 00000000 .loop...........
│ │ │ │ │ │ │    0x00037de0 01000000 00000000 01000000 00000000 ................
│ │ │ │ │ │ │    0x00037df0 01000000 00000000 01000000 00000000 ................
│ │ │ │ │ │ │    0x00037e00 01000000 00000000 00000000 00000000 ................
│ │ │ │ │ │ │    0x00037e10 00000000 00000000 fc130000 00000000 ................
│ │ │ │ │ │ │ +  0x00037e20 2f627569 6c642f62 75696c64 5f313637 /build/build_167
│ │ │ │ │ │ │ +  0x00037e30 3362365f 64756e65 00000000 00000007 3b6_dune........
│ │ │ │ │ │ │ -  0x00037e20 2f627569 6c642f62 75696c64 5f623339 /build/build_b39
│ │ │ │ │ │ │ -  0x00037e30 3966315f 64756e65 00000000 00000007 9f1_dune........
│ │ │ │ │ │ │    0x00037e40 fc070000 00000000 00000000 00000007 ................
│ │ │ │ │ │ │    0x00037e50 fc0b0000 00000000 706f7374 67726573 ........postgres
│ │ │ │ │ │ │    0x00037e60 00000000 00000007 00000000 00000000 ................
│ │ │ │ │ │ │    0x00037e70 00000000 00000000 00000000 00000000 ................
│ │ │ │ │ │ │    0x00037e80 f70f0000 00000000 00000000 00000000 ................
│ │ │ │ │ │ │    0x00037e90 07000000 000000f9 00000000 00000000 ................
│ │ │ │ │ │ │    0x00037ea0 f70f0000 00000000 00000000 00000000 ................
│ │ │ │ │ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml/5.5.2/site-lib/pgocaml/PGOCaml_config.ml
│ │ │ │ │ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml/5.5.2/site-lib/pgocaml/PGOCaml_config.ml
│ │ │ │ │ │ @@ -1,5 +1,5 @@
│ │ │ │ │ │  let default_port = 5432
│ │ │ │ │ │  let default_user = "postgres"
│ │ │ │ │ │  let default_password = ""
│ │ │ │ │ │ +let default_unix_domain_socket_dir = "/build/build_1673b6_dune"
│ │ │ │ │ │ -let default_unix_domain_socket_dir = "/build/build_b399f1_dune"
│ │ │ │ │ │  let default_comment_src_loc = false
│ │ │ │ │ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml/5.5.2/site-lib/pgocaml/pGOCaml.cmx
│ │ │ │ │ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml/5.5.2/site-lib/pgocaml/pGOCaml.cmx
│ │ │ │ │ │ @@ -69,16 +69,16 @@
│ │ │ │ │ │  00000440: 39be f697 dc7b 51b1 a0a0 2b43 616c 656e  9....{Q...+Calen
│ │ │ │ │ │  00000450: 6461 724c 6962 9030 e385 1ad7 e4f9 2545  darLib.0......%E
│ │ │ │ │ │  00000460: dc38 e753 d936 f6d1 40a0 a024 556e 6978  .8.S.6..@..$Unix
│ │ │ │ │ │  00000470: 9030 33df 4213 3349 5c65 be19 0964 e422  .03.B.3I\e...d."
│ │ │ │ │ │  00000480: 1c30 a0a0 2653 7464 6c69 6290 30a3 0538  .0..&Stdlib.0..8
│ │ │ │ │ │  00000490: e9a8 8872 d3e5 a64b 55ad edcd f8a0 a02f  ...r...KU....../
│ │ │ │ │ │  000004a0: 5047 4f43 616d 6c5f 6765 6e65 7269 6390  PGOCaml_generic.
│ │ │ │ │ │ +000004b0: 306e c7de 7d81 d61b 9d3c c2b2 cf3c 1cab  0n..}....<...<..
│ │ │ │ │ │ +000004c0: dd40 a042 4040 4090 9108 0001 cf00 9108  .@.B@@@.........
│ │ │ │ │ │ -000004b0: 3027 c29a 9ae0 37c1 0b36 7ec2 9546 24aa  0'....7..6~..F$.
│ │ │ │ │ │ -000004c0: 3440 a042 4040 4090 9108 0001 cf00 9108  4@.B@@@.........
│ │ │ │ │ │  000004d0: 0000 3700 a0e0 3663 616d 6c50 474f 4361  ..7...6camlPGOCa
│ │ │ │ │ │  000004e0: 6d6c 2e72 6574 7572 6e5f 3237 3541 4190  ml.return_275AA.
│ │ │ │ │ │  000004f0: a0a0 90a0 2178 0101 1540 9004 0341 4140  ....!x...@...AA@
│ │ │ │ │ │  00000500: a0e0 3363 616d 6c50 474f 4361 6d6c 2e3e  ..3camlPGOCaml.>
│ │ │ │ │ │  00000510: 3e3d 5f32 3738 4241 90a0 a090 a021 7601  >=_278BA.....!v.
│ │ │ │ │ │  00000520: 0118 a090 a021 6601 0119 40b3 9004 04a0  .....!f...@.....
│ │ │ │ │ │  00000530: 9004 0a40 a008 0000 2300 2e73 7263 2f50  ...@....#..src/P
│ │ │ │ │ │ @@ -693,9 +693,9 @@
│ │ │ │ │ │  00002b40: 2005 011d 0501 1a05 0117 0501 1405 0111   ...............
│ │ │ │ │ │  00002b50: 0501 0e05 010b 04f5 04f2 04dd 04cc 04bb  ................
│ │ │ │ │ │  00002b60: 04a6 0492 048f 048c 0482 0478 046e 046b  ...........x.n.k
│ │ │ │ │ │  00002b70: 0468 0465 043f 043c 0439 0436 042b 0428  .h.e.?.<.9.6.+.(
│ │ │ │ │ │  00002b80: 0425 0422 041f 040d 040a 0407 4040 0505  .%."........@@..
│ │ │ │ │ │  00002b90: 3c05 0532 0505 1b05 0509 0505 0605 0503  <..2............
│ │ │ │ │ │  00002ba0: 0504 ec05 04d7 0504 d405 04c5 0504 b605  ................
│ │ │ │ │ │ +00002bb0: 04a7 0504 a440 4040 0d0c 177b 6916 07ce  .....@@@...{i...
│ │ │ │ │ │ +00002bc0: 2567 ba71 9b67 0023                      %g.q.g.#
│ │ │ │ │ │ -00002bb0: 04a7 0504 a440 4040 1c88 93ba 7c7a c4be  .....@@@....|z..
│ │ │ │ │ │ -00002bc0: 3b9a 827d 0830 6a53                      ;..}.0jS
│ │ │ │ │ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml/5.5.2/site-lib/pgocaml/pGOCaml_config.cmt
│ │ │ │ │ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml/5.5.2/site-lib/pgocaml/pGOCaml_config.cmt
│ │ │ │ │ │┄ 'ocamlobjinfo' not available in path. Falling back to binary comparison.
│ │ │ │ │ │ @@ -240,16 +240,16 @@
│ │ │ │ │ │  00000ef0: c004 7644 0050 0072 40b1 0502 d043 41b0  ..vD.P.r@....CA.
│ │ │ │ │ │  00000f00: c004 7944 0050 0054 c004 7a44 0050 0072  ..yD.P.T..zD.P.r
│ │ │ │ │ │  00000f10: 4040 c096 c0b3 0501 1240 9040 0205 f5e1  @@.......@.@....
│ │ │ │ │ │  00000f20: 0040 0107 8241 4001 0781 0800 0037 0005  .@...A@......7..
│ │ │ │ │ │  00000f30: 020d 0502 0d05 020d 0502 0d05 020d 0502  ................
│ │ │ │ │ │  00000f40: 0d05 020d 0502 0d40 b004 2a04 3ad0 0431  .......@..*.:..1
│ │ │ │ │ │  00000f50: 4004 3440 0435 4040 4040 e091 b238 2f62  @.4@.5@@@@...8/b
│ │ │ │ │ │ +00000f60: 7569 6c64 2f62 7569 6c64 5f31 3637 3362  uild/build_1673b
│ │ │ │ │ │ +00000f70: 365f 6475 6e65 b0c0 0488 4400 5000 76c0  6_dune....D.P.v.
│ │ │ │ │ │ -00000f60: 7569 6c64 2f62 7569 6c64 5f62 3339 3966  uild/build_b399f
│ │ │ │ │ │ -00000f70: 315f 6475 6e65 b0c0 0488 4400 5000 76c0  1_dune....D.P.v.
│ │ │ │ │ │  00000f80: 0489 4400 5001 008e 4040 b0c0 048b 4400  ..D.P...@@....D.
│ │ │ │ │ │  00000f90: 5000 75c0 048c 4400 5001 008f 4040 0410  P.u...D.P...@@..
│ │ │ │ │ │  00000fa0: 040d 4041 40b0 c004 8e44 0050 0050 c004  ..@A@....D.P.P..
│ │ │ │ │ │  00000fb0: 8f44 0050 0100 8f40 40b0 c004 9144 0050  .D.P...@@....D.P
│ │ │ │ │ │  00000fc0: 0050 c004 9244 0050 0100 8f40 0413 a0b0  .P...D.P...@....
│ │ │ │ │ │  00000fd0: a140 a0d0 e0b0 a037 6465 6661 756c 745f  .@.....7default_
│ │ │ │ │ │  00000fe0: 636f 6d6d 656e 745f 7372 635f 6c6f 6301  comment_src_loc.
│ │ │ │ │ │ @@ -391,16 +391,16 @@
│ │ │ │ │ │  00001860: a0a0 20a0 0429 a004 28a0 0427 a004 26a0  .. ..)..(..'..&.
│ │ │ │ │ │  00001870: 0425 a004 24a0 0423 a004 22a0 0421 a004  .%..$..#.."..!..
│ │ │ │ │ │  00001880: 20a0 041f a004 1ea0 041d a004 1ca0 041b   ...............
│ │ │ │ │ │  00001890: a009 412f 6e69 782f 7374 6f72 652f 7139  ..A/nix/store/q9
│ │ │ │ │ │  000018a0: 7373 3879 7768 7a61 3735 7763 766d 6d77  ss8ywhza75wcvmmw
│ │ │ │ │ │  000018b0: 6c77 6766 6a6c 336b 6163 7877 3972 2d6f  lwgfjl3kacxw9r-o
│ │ │ │ │ │  000018c0: 6361 6d6c 2d35 2e35 2e32 2f6c 6962 2f6f  caml-5.5.2/lib/o
│ │ │ │ │ │ +000018d0: 6361 6d6c 4040 9030 08e6 d8b4 5518 4506  caml@@.0....U.E.
│ │ │ │ │ │ +000018e0: fde3 3a0f 285c 6546 0800 0037 0005 02a0  ..:.(\eF...7....
│ │ │ │ │ │ -000018d0: 6361 6d6c 4040 9030 82dc 789f 54ad 9999  caml@@.0..x.T...
│ │ │ │ │ │ -000018e0: 2978 46a4 e0c4 b3b3 0800 0037 0005 02a0  )xF........7....
│ │ │ │ │ │  000018f0: 0502 a005 02a0 0502 a005 02a0 0502 a005  ................
│ │ │ │ │ │  00001900: 02a0 0502 a040 0502 9f40 4040 a0a0 3843  .....@...@@@..8C
│ │ │ │ │ │  00001910: 616d 6c69 6e74 6572 6e61 6c46 6f72 6d61  amlinternalForma
│ │ │ │ │ │  00001920: 7442 6173 6963 7390 30f9 cffa f08a 26af  tBasics.0.....&.
│ │ │ │ │ │  00001930: d0f4 0a67 89c2 2e72 9da0 a005 0373 9030  ...g...r.....s.0
│ │ │ │ │ │  00001940: 2e4d 56b1 1a7b 0341 86a8 908d bd4a 642a  .MV..{.A.....Jd*
│ │ │ │ │ │  00001950: a0a0 0501 2b90 3042 a1ed bc6b c6db bcc6  ....+.0B...k....
│ │ │ │ │ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml/5.5.2/site-lib/pgocaml/pGOCaml_config.cmx
│ │ │ │ │ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml/5.5.2/site-lib/pgocaml/pGOCaml_config.cmx
│ │ │ │ │ │ @@ -11,10 +11,10 @@
│ │ │ │ │ │  000000a0: 89c2 2e72 9d40 4040 4040 9091 d092 9101  ...r.@@@@@......
│ │ │ │ │ │  000000b0: 1538 92a0 3463 616d 6c50 474f 4361 6d6c  .8..4camlPGOCaml
│ │ │ │ │ │  000000c0: 5f63 6f6e 6669 672e 3190 9628 706f 7374  _config.1..(post
│ │ │ │ │ │  000000d0: 6772 6573 92a0 3463 616d 6c50 474f 4361  gres..4camlPGOCa
│ │ │ │ │ │  000000e0: 6d6c 5f63 6f6e 6669 672e 3290 9620 92a0  ml_config.2.. ..
│ │ │ │ │ │  000000f0: 3463 616d 6c50 474f 4361 6d6c 5f63 6f6e  4camlPGOCaml_con
│ │ │ │ │ │  00000100: 6669 672e 3390 9638 2f62 7569 6c64 2f62  fig.3..8/build/b
│ │ │ │ │ │ +00000110: 7569 6c64 5f31 3637 3362 365f 6475 6e65  uild_1673b6_dune
│ │ │ │ │ │ +00000120: 9291 4040 4040 e412 309c ac45 c7a7 175b  ..@@@@..0..E...[
│ │ │ │ │ │ +00000130: b915 ffd3 06e9                           ......
│ │ │ │ │ │ -00000110: 7569 6c64 5f62 3339 3966 315f 6475 6e65  uild_b399f1_dune
│ │ │ │ │ │ -00000120: 9291 4040 4040 cf36 0597 1cfb af28 e85d  ..@@@@.6.....(.]
│ │ │ │ │ │ -00000130: 6058 3812 0c7b                           `X8..{
│ │ │ │ │ │   --- /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev/lib/ocaml/5.5.2/site-lib/pgocaml/pGOCaml_generic.cmx
│ │ │ │ │ ├── +++ /nix/store/a9nm2yqh1in97xyyxw9yzwn3ndm3gvc6-ocaml5.5.2-pgocaml-4.4.0-dev.check/lib/ocaml/5.5.2/site-lib/pgocaml/pGOCaml_generic.cmx
│ │ │ │ │ │ @@ -289,16 +289,16 @@
│ │ │ │ │ │  00001200: 3da0 a039 5365 7870 6c69 6230 5f5f 5365  =..9Sexplib0__Se
│ │ │ │ │ │  00001210: 7870 5f63 6f6e 765f 6572 726f 7290 3066  xp_conv_error.0f
│ │ │ │ │ │  00001220: 065d d11a a64a 316e 8ea7 af94 b0a3 20a0  .]...J1n...... .
│ │ │ │ │ │  00001230: a027 5272 6573 756c 7490 3016 1138 b0d3  .'Rresult.0..8..
│ │ │ │ │ │  00001240: d188 9674 9e1b 420d 7699 c1a0 a022 5265  ...t..B.v...."Re
│ │ │ │ │ │  00001250: 9030 c520 e191 1108 7907 f7ea 9007 1329  .0. ....y......)
│ │ │ │ │ │  00001260: 4ddc a0a0 2e50 474f 4361 6d6c 5f63 6f6e  M....PGOCaml_con
│ │ │ │ │ │ +00001270: 6669 6790 30e4 1230 9cac 45c7 a717 5bb9  fig.0..0..E...[.
│ │ │ │ │ │ +00001280: 15ff d306 e9a0 a02b 5047 4f43 616d 6c5f  .......+PGOCaml_
│ │ │ │ │ │ -00001270: 6669 6790 30cf 3605 971c fbaf 28e8 5d60  fig.0.6.....(.]`
│ │ │ │ │ │ -00001280: 5838 120c 7ba0 a02b 5047 4f43 616d 6c5f  X8..{..+PGOCaml_
│ │ │ │ │ │  00001290: 6175 7890 302c 25f2 32d0 53d7 8c13 ab83  aux.0,%.2.S.....
│ │ │ │ │ │  000012a0: f098 8820 b5a0 a023 4865 7890 30cf 0a56  ... ...#Hex.0..V
│ │ │ │ │ │  000012b0: 1bd6 5368 7af6 3320 58d4 3249 4ca0 a023  ..Shz.3 X.2IL..#
│ │ │ │ │ │  000012c0: 4373 7690 3089 a622 5ea2 6994 51f2 4697  Csv.0.."^.i.Q.F.
│ │ │ │ │ │  000012d0: b7b4 b769 08a0 a036 4361 6c65 6e64 6172  ...i...6Calendar
│ │ │ │ │ │  000012e0: 4c69 625f 5f54 696d 655f 5a6f 6e65 9030  Lib__Time_Zone.0
│ │ │ │ │ │  000012f0: 094a 0ea2 4ef7 7ccd 988d 6789 445b cb4f  .J..N.|...g.D[.O
│ │ │ │ │ │ @@ -851,9 +851,9 @@
│ │ │ │ │ │  00003520: 4361 6d6c 5f67 656e 6572 6963 2e74 696d  Caml_generic.tim
│ │ │ │ │ │  00003530: 6573 7461 6d70 5f61 7272 6179 5f6f 665f  estamp_array_of_
│ │ │ │ │ │  00003540: 7374 7269 6e67 5f34 3335 3241 4040 4141  string_4352A@@AA
│ │ │ │ │ │  00003550: 40a0 e009 3263 616d 6c50 474f 4361 6d6c  @...2camlPGOCaml
│ │ │ │ │ │  00003560: 5f67 656e 6572 6963 2e61 7262 6974 7261  _generic.arbitra
│ │ │ │ │ │  00003570: 7279 5f61 7272 6179 5f6f 665f 7374 7269  ry_array_of_stri
│ │ │ │ │ │  00003580: 6e67 5f34 3335 3542 4040 4141 4040 4040  ng_4355B@@AA@@@@
│ │ │ │ │ │ +00003590: 4040 6ec7 de7d 81d6 1b9d 3cc2 b2cf 3c1c  @@n..}....<...<.
│ │ │ │ │ │ +000035a0: abdd                                     ..
│ │ │ │ │ │ -00003590: 4040 27c2 9a9a e037 c10b 367e c295 4624  @@'....7..6~..F$
│ │ │ │ │ │ -000035a0: aa34                                     .4
```
### Notify maintainers

@vbgl

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is not a [duplicate of any known issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%226.topic%3A+reproducible+builds%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/605513
