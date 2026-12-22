From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: sing-geosite
Date: Tue, 22 Dec 2026 21:22:30 +0000
Message-ID: <606148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606148
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

ae4541ea869b892618dc1ab851f5559c833a22ff

### Introduction

Building **sing-geosite** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A sing-geosite && nix-build '<nixpkgs>' -A sing-geosite --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#sing-geosite && nix build nixpkgs#sing-geosite --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A sing-geosite)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#sing-geosite)
```
### Diffoscope log
```console
--- /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538
+++ /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538.check
│   --- /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538/share
├── +++ /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538.check/share
│ │   --- /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538/share/sing-box
│ ├── +++ /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538.check/share/sing-box
│ │ │   --- /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538/share/sing-box/rule-set
│ │ ├── +++ /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538.check/share/sing-box/rule-set
│ │ │ │   --- /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538/share/sing-box/rule-set/geosite-cn.srs
│ │ │ ├── +++ /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538.check/share/sing-box/rule-set/geosite-cn.srs
│ │ │ │ @@ -3543,269 +3543,269 @@
│ │ │ │  0000dd60: 0a5a 6d20 013c 1e8c adc9 0b9f b70e 0d04  .Zm .<..........
│ │ │ │  0000dd70: 10b2 0718 4980 1c29 adbd 104a 69c0 8530  ....I..)...Ji..0
│ │ │ │  0000dd80: bf1c 09bb 03dc d717 1733 e24a 9b72 d49c  .........3.J.r..
│ │ │ │  0000dd90: eb99 62c8 f961 a460 e50e b876 6d45 a60c  ..b..a.`...vmE..
│ │ │ │  0000dda0: 3f00 1552 63aa a162 ec8f 265a 834b c1b4  ?..Rc..b..&Z.K..
│ │ │ │  0000ddb0: 4d30 915b 631d 097c dc20 7b90 c43d 169a  M0.[c..|. {..=..
│ │ │ │  0000ddc0: bd42 b218 d279 954d e5ce f9c9 c054 c2d5  .B...y.M.....T..
│ │ │ │ +0000ddd0: 7b0b d8fe 7f8c 7dcb 92e4 38b2 9d16 5a68  {.....}...8...Zh
│ │ │ │ +0000dde0: 7356 5a6a a3c5 2c66 d4c2 5166 6557 4dd7  sVZj..,f..QfeWM.
│ │ │ │ +0000ddf0: 425f 724b 6de6 7420 4814 f14a 3818 cc08  B_rKm.t H..J8...
│ │ │ │ +0000de00: b5be 5d32 4464 5f69 a42b b3eb 34cb 6046  ..]2Dd_i.+..4.`F
[snip]
│ │ │ │ -0000edf0: 6dcd 764b d1da b3e4 7ffd d796 7caf 219c  m.vK........|.!.
│ │ │ │ -0000ee00: aa8c 11f2 90bf fd7c 96fe 8fff 5c27 48b0  .......|....\'H.
│ │ │ │ -0000ee10: 673f 68fd d37f fa5d 63fd 11c3 ff69 febf  g?h....]c....i..
│ │ │ │ -0000ee20: d8e6 fff5 6ffe f700 23d0 aec8            ....o...#...
│ │ │ │ ├── stat {}
│ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │
│ │ │ │ │ +  Size: 60973     	Blocks: 122        IO Block: 61440  regular file
│ │ │ │ │ -  Size: 60972     	Blocks: 122        IO Block: 61440  regular file
│ │ │ │ │  Device: 0,34	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │
│ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │   --- /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538/share/sing-box/rule-set/geosite-geolocation-!cn.srs
│ │ │ ├── +++ /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538.check/share/sing-box/rule-set/geosite-geolocation-!cn.srs
│ │ │ │ @@ -9473,1041 +9473,1042 @@
│ │ │ │  00025000: 9f1e 4495 a30c f695 040f 9055 8bab 496b  ..D........U..Ik
│ │ │ │  00025010: 5280 0d43 262d 03cc 10e1 2141 0726 6652  R..C&-....!A.&fR
│ │ │ │  00025020: 7293 2e3b e1a0 f0b3 ee2b 1849 1091 156f  r..;.....+.I...o
│ │ │ │  00025030: 1879 a271 48d5 8c49 54bc 6ae1 8e2a 7d41  .y.qH..IT.j..*}A
│ │ │ │  00025040: 2986 281d dc1d fbac 69ee 2dcf d30b 55fa  ).(.....i.-...U.
│ │ │ │  00025050: f2bf ee91 a32f 409d 2346 ca00 0099 14e4  ...../@.#F......
│ │ │ │  00025060: a6cf 2aa6 bc15 5190 e001 37fe df53 f7ff  ..*...Q...7..S..
│ │ │ │ +00025070: d1f5 6f4b 93e3 c8be 2726 99e9 f677 25ed  ..oK....'&...w%.
│ │ │ │ +00025080: ad99 597b 4633 526b d46d 6bf3 6ff9 65d6  ..Y{F3Rk.mk.o.e.
│ │ │ │ +00025090: f16a eb42 6fa0 cbaa 5e66 0ed0 1944 0509  .j.Bo...^f...D..
│ │ │ │ +000250a0: b000 300e 39b9 9e43 8f2b 1919 5fd6 a17b  ..0.9..C.+.._..{
│ │ │ │ +000250b0: 8955 19f1 0541 020e f811 0e87 2363 bdc7  .U...A......#c..
│ │ │ │ +000250c0: 2ed5 dd72 0d0a 5edb 94bb 8d39 85aa 7979  ...r..^....9..yy
[snip]
│ │ │ │ -000290b0: 3f7d fcf4 ed77 c75f 9f7e faf4 cd31 a13d  ?}...w._.~...1.=
│ │ │ │ -000290c0: f5c8 b787 c879 4d6c df3e 7df3 ddf7 bf4f  .....yMl.>}....O
│ │ │ │ -000290d0: bddf fbf2 cb31 4f7b efcb ea5f 9b8c a599  .....1O{..._....
│ │ │ │ -000290e0: 7dd5 62cf b27f 65d7 cfcf 3fab bf77 685c  }.b...e...?..wh\
│ │ │ │ -000290f0: b7eb 617a 1eb6 76c9 e397 9799 3295 d344  ..az..v.....2..D
│ │ │ │ -00029100: d9db dffe f2ff fbdf fcff 0700 978f 1d18  ................
│ │ │ │ ├── stat {}
│ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │
│ │ │ │ │ +  Size: 168224    	Blocks: 354        IO Block: 131072 regular file
│ │ │ │ │ -  Size: 168208    	Blocks: 354        IO Block: 131072 regular file
│ │ │ │ │  Device: 0,34	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │
│ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
│ │ │ │   --- /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538/share/sing-box/rule-set/geosite-geolocation-cn.srs
│ │ │ ├── +++ /nix/store/44sb005n5h9ygs8dc712r16jnkryb42i-sing-geosite-20261212083538.check/share/sing-box/rule-set/geosite-geolocation-cn.srs
│ │ │ │ @@ -3542,268 +3542,268 @@
│ │ │ │  0000dd50: 0301 84ec 0146 1220 474a 6b2f 8452 1a70  .....F. GJk/.R.p
│ │ │ │  0000dd60: 21cc 2f47 c2ee 00f7 f5c5 c58c b8d2 a61c  !./G............
│ │ │ │  0000dd70: 35e7 7aa6 1872 7e18 2958 b903 ae5d 5b91  5.z..r~.)X...][.
│ │ │ │  0000dd80: 29c3 0f40 85d4 986a a818 fba3 89d6 e052  )..@...j.......R
│ │ │ │  0000dd90: 306d 134c e4d6 5847 021f 37c8 1e24 718f  0m.L..XG..7..$q.
│ │ │ │  0000dda0: 8566 af90 2c86 745e 6553 b973 7e32 3095  .f..,.t^eS.s~20.
│ │ │ │  0000ddb0: 70f5 de02 362a 833c 9b80 704f 646e b2e5  p...6*.<..pOdn..
│ │ │ │ +0000ddc0: 101a dc87 3882 fb12 c1f0 ff63 ecdb 9924  ....8......c...$
│ │ │ │ +0000ddd0: c791 f064 c890 f359 32e5 c858 e34e 2b7c  ...d...Y2..X.N+|
│ │ │ │ +0000dde0: ea9e de99 dd31 f44b 6eb4 11c9 048a c410  .....1.Kn.......
│ │ │ │ +0000ddf0: af41 82c5 aed2 eab7 4b81 aade 934e 3a45  .A......K....N:E
│ │ │ │ +0000de00: 5c32 a28b 5d45 9020 1e89 2f5f 4820 f27c  \2..]E. ../_H .|
[snip]
│ │ │ │ -0000edc0: 4789 9fff f8fe b9fe f5db f9bf 3eff ef6f  G...........>..o
│ │ │ │ -0000edd0: 5c6b 5d53 b846 1fea b3e4 7fff 674b be17  \k]S.F......gK..
│ │ │ │ -0000ede0: e7a6 2aa3 bbd4 e5b7 efcf d2ff f91f 7582  ..*...........u.
│ │ │ │ -0000edf0: b8f0 ec07 2d3f fd97 dfd5 976f defd bfe6  ....-?.....o....
│ │ │ │ -0000ee00: ff9b 6dfe 3fff eeff 0e00 f05b c467       ..m.?......[.g
│ │ │ │ ├── stat {}
│ │ │ │ │ @@ -1,7 +1,7 @@
│ │ │ │ │
│ │ │ │ │ +  Size: 60941     	Blocks: 122        IO Block: 61440  regular file
│ │ │ │ │ -  Size: 60942     	Blocks: 122        IO Block: 61440  regular file
│ │ │ │ │  Device: 0,34	Access: (0444/-r--r--r--)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │ │ │
│ │ │ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
### Notify maintainers

@linsui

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606148
