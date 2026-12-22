From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: coroot
Date: Tue, 22 Dec 2026 00:56:02 +0000
Message-ID: <605788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605788
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

ae4541ea869b892618dc1ab851f5559c833a22ff

### Introduction

Building **coroot** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A coroot && nix-build '<nixpkgs>' -A coroot --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#coroot && nix build nixpkgs#coroot --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A coroot)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#coroot)
```
### Diffoscope log
```console
--- /nix/store/qpc1d93sssrdjd46anhxjb0i4nw8hfx3-coroot-1.29.0
+++ /nix/store/qpc1d93sssrdjd46anhxjb0i4nw8hfx3-coroot-1.29.0.check
│   --- /nix/store/qpc1d93sssrdjd46anhxjb0i4nw8hfx3-coroot-1.29.0/bin
├── +++ /nix/store/qpc1d93sssrdjd46anhxjb0i4nw8hfx3-coroot-1.29.0.check/bin
│ │   --- /nix/store/qpc1d93sssrdjd46anhxjb0i4nw8hfx3-coroot-1.29.0/bin/coroot
│ ├── +++ /nix/store/qpc1d93sssrdjd46anhxjb0i4nw8hfx3-coroot-1.29.0.check/bin/coroot
│ │ ├── strings --all --bytes=8 {}
[...]
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -9089,15 +9089,15 @@
│ │ │    0x016a37e0 5d2a2454 7970652e 496e6469 72656374 ]*$Type.Indirect
│ │ │    0x016a37f0 20617267 756d656e 74203153 6c696365  argument 1Slice
│ │ │    0x016a3800 54797065 2e4c656e 20617267 756d656e Type.Len argumen
│ │ │    0x016a3810 74203153 6c696365 54797065 2e436170 t 1SliceType.Cap
│ │ │    0x016a3820 20617267 756d656e 74203166 61696c65  argument 1faile
│ │ │    0x016a3830 6420746f 206c6f61 6420636f 6e666967 d to load config
│ │ │    0x016a3840 3a202573 73746174 69632f6a 732f6170 : %sstatic/js/ap
│ │ │ +  0x016a3850 702e3531 66363736 38302e6a 736e6f20 p.51f67680.jsno
│ │ │ -  0x016a3850 702e3431 36366232 63622e6a 736e6f20 p.4166b2cb.jsno
│ │ │    0x016a3860 68657820 64617461 20666f72 20257820 hex data for %x
│ │ │    0x016a3870 73747269 6e676874 74703a20 696e7661 stringhttp: inva
│ │ │    0x016a3880 6c696420 636f6f6b 6965206e 616d6568 lid cookie nameh
│ │ │    0x016a3890 74747073 65727665 636f6e74 656e746d ttpservecontentm
│ │ │    0x016a38a0 61787261 6e676573 636f6e6e 65637469 axrangesconnecti
│ │ │    0x016a38b0 6f6e2069 7320756e 61766169 6c61626c on is unavailabl
│ │ │    0x016a38c0 65687474 703a2069 6e76616c 69642043 ehttp: invalid C
│ │ │ @@ -11348,16 +11348,16 @@
│ │ │    0x016ac510 6d672f69 636f6e73 2f617773 2d646172 mg/icons/aws-dar
│ │ │    0x016ac520 6b2e7376 67737461 7469632f 696d672f k.svgstatic/img/
│ │ │    0x016ac530 69636f6e 732f6763 702d6461 726b2e73 icons/gcp-dark.s
│ │ │    0x016ac540 76677374 61746963 2f696d67 2f746563 vgstatic/img/tec
│ │ │    0x016ac550 682d6963 6f6e732f 6b33732e 73766773 h-icons/k3s.svgs
│ │ │    0x016ac560 74617469 632f696d 672f7465 63682d69 tatic/img/tech-i
│ │ │    0x016ac570 636f6e73 2f706870 2e737667 73746174 cons/php.svgstat
│ │ │ +  0x016ac580 69632f6a 732f6170 702e3531 66363736 ic/js/app.51f676
│ │ │ +  0x016ac590 38302e6a 732e6d61 70737461 7469632f 80.js.mapstatic/
│ │ │ -  0x016ac580 69632f6a 732f6170 702e3431 36366232 ic/js/app.4166b2
│ │ │ -  0x016ac590 63622e6a 732e6d61 70737461 7469632f cb.js.mapstatic/
│ │ │    0x016ac5a0 72656164 6d652f73 65727669 63652d6d readme/service-m
│ │ │    0x016ac5b0 61702e70 6e677379 6e746178 20657272 ap.pngsyntax err
│ │ │    0x016ac5c0 6f722073 63616e6e 696e6720 626f6f6c or scanning bool
│ │ │    0x016ac5d0 65616e68 7474703a 20273d27 206e6f74 eanhttp: '=' not
│ │ │    0x016ac5e0 20666f75 6e642069 6e20636f 6f6b6965  found in cookie
│ │ │    0x016ac5f0 4d6f6e2c 20303220 4a616e20 32303036 Mon, 02 Jan 2006
│ │ │    0x016ac600 2031353a 30343a30 3520474d 54687474  15:04:05 GMThtt
│ │ │ @@ -37079,15 +37079,15 @@
│ │ │    0x01710d40 3d227b7b 2e426173 65506174 687d7d73 ="{{.BasePath}}s
│ │ │    0x01710d50 74617469 632f6a73 2f636875 6e6b2d76 tatic/js/chunk-v
│ │ │    0x01710d60 656e646f 72732e38 30666163 3136612e endors.80fac16a.
│ │ │    0x01710d70 6a73223e 3c2f7363 72697074 3e3c7363 js"></script><sc
│ │ │    0x01710d80 72697074 20646566 65723d22 64656665 ript defer="defe
│ │ │    0x01710d90 72222073 72633d22 7b7b2e42 61736550 r" src="{{.BaseP
│ │ │    0x01710da0 6174687d 7d737461 7469632f 6a732f61 ath}}static/js/a
│ │ │ +  0x01710db0 70702e35 31663637 3638302e 6a73223e pp.51f67680.js">
│ │ │ -  0x01710db0 70702e34 31363662 3263622e 6a73223e pp.4166b2cb.js">
│ │ │    0x01710dc0 3c2f7363 72697074 3e3c6c69 6e6b2068 </script><link h
│ │ │    0x01710dd0 7265663d 227b7b2e 42617365 50617468 ref="{{.BasePath
│ │ │    0x01710de0 7d7d7374 61746963 2f637373 2f636875 }}static/css/chu
│ │ │    0x01710df0 6e6b2d76 656e646f 72732e37 38363863 nk-vendors.7868c
│ │ │    0x01710e00 3561332e 63737322 2072656c 3d227374 5a3.css" rel="st
│ │ │    0x01710e10 796c6573 68656574 223e3c6c 696e6b20 ylesheet"><link
│ │ │    0x01710e20 68726566 3d227b7b 2e426173 65506174 href="{{.BasePat
│ │ │ @@ -408559,15 +408559,15 @@
│ │ │    0x01cbbec0 6e64286e 756c6c2c 692e7075 73682e62 nd(null,i.push.b
│ │ │    0x01cbbed0 696e6428 6929297d 28293b76 61722069 ind(i))}();var i
│ │ │    0x01cbbee0 3d732e4f 28766f69 6420302c 5b353034 =s.O(void 0,[504
│ │ │    0x01cbbef0 5d2c6675 6e637469 6f6e2829 7b726574 ],function(){ret
│ │ │    0x01cbbf00 75726e20 73283637 3435297d 293b693d urn s(6745)});i=
│ │ │    0x01cbbf10 732e4f28 69297d29 28293b0a 2f2f2320 s.O(i)})();.//#
│ │ │    0x01cbbf20 736f7572 63654d61 7070696e 6755524c sourceMappingURL
│ │ │ +  0x01cbbf30 3d617070 2e353166 36373638 302e6a73 =app.51f67680.js
│ │ │ -  0x01cbbf30 3d617070 2e343136 36623263 622e6a73 =app.4166b2cb.js
│ │ │    0x01cbbf40 2e6d6170 00010000 000b0080 00030030 .map...........0
│ │ │    0x01cbbf50 47535542 208b257a 00000138 00000054 GSUB .%z...8...T
│ │ │    0x01cbbf60 4f532f32 4fb35bd3 0000018c 00000056 OS/2O.[........V
│ │ │    0x01cbbf70 636d6170 5b184fba 00007214 000152aa cmap[.O...r...R.
│ │ │    0x01cbbf80 676c7966 1a121b9e 000234f4 000f0dfc glyf......4.....
│ │ │    0x01cbbf90 68656164 61224081 000000e0 00000036 heada"@........6
│ │ │    0x01cbbfa0 68686561 03c61dc9 000000bc 00000024 hhea...........$
│ │ │ @@ -566299,16 +566299,16 @@
│ │ │    0x01f24180 6c6f636b 2d706572 63656e74 2d6f7574 lock-percent-out
│ │ │    0x01f24190 6c696e65 0672656e 616d6512 72656e61 line.rename.rena
│ │ │    0x01f241a0 6d652d62 6f782d6f 75746c69 6e650e72 me-box-outline.r
│ │ │    0x01f241b0 656e616d 652d6f75 746c696e 650b6163 ename-outline.ac
│ │ │    0x01f241c0 636f756e 742d7461 67136163 636f756e count-tag.accoun
│ │ │    0x01f241d0 742d7461 672d6f75 746c696e 65000000 t-tag-outline...
│ │ │    0x01f241e0 7b227665 7273696f 6e223a33 2c226669 {"version":3,"fi
│ │ │ +  0x01f241f0 6c65223a 226a732f 6170702e 35316636 le":"js/app.51f6
│ │ │ +  0x01f24200 37363830 2e6a7322 2c226d61 7070696e 7680.js","mappin
│ │ │ -  0x01f241f0 6c65223a 226a732f 6170702e 34313636 le":"js/app.4166
│ │ │ -  0x01f24200 62326362 2e6a7322 2c226d61 7070696e b2cb.js","mappin
│ │ │    0x01f24210 6773223a 22773242 41494141 2c454141 gs":"w2BAIAA,EAA
│ │ │    0x01f24220 41412c47 41414943 2c494141 49432c45 AA,GAAIC,IAAIC,E
│ │ │    0x01f24230 41414141 2c474145 522c4941 4141432c AAAA,GAER,IAAAC,
│ │ │    0x01f24240 45414141 2c494141 6d42442c 45414141 EAAA,IAAmBD,EAAA
│ │ │    0x01f24250 412c4541 41512c43 41437642 452c4d41 A,EAAQ,CACvBE,MA
│ │ │    0x01f24260 414f2c43 41434843 2c534141 552c4f41 AO,CACHC,SAAU,OA
│ │ │    0x01f24270 4564432c 4d41414f 2c434143 48432c4f EdC,MAAO,CACHC,O
│ │ │ @@ -1390939,16 +1390939,16 @@
│ │ │    0x02bb9580 0f000000 00000000 c99a7101 00000000 ..........q.....
│ │ │    0x02bb9590 77090000 00000000 db82f5dc d474981c w............t..
│ │ │    0x02bb95a0 413524a9 d76e74b3 7ba56801 00000000 A5$..nt.{.h.....
│ │ │    0x02bb95b0 0b000000 00000000 00000000 00000000 ................
│ │ │    0x02bb95c0 00000000 00000000 00000000 00000000 ................
│ │ │    0x02bb95d0 00000000 00000000 8a3b6901 00000000 .........;i.....
│ │ │    0x02bb95e0 11000000 00000000 430a7101 00000000 ........C.q.....
│ │ │ +  0x02bb95f0 d9040000 00000000 d0e0b43f d28f6aa2 ...........?..j.
│ │ │ +  0x02bb9600 13c62a1f 13b8da79 5e8e6801 00000000 ..*....y^.h.....
│ │ │ -  0x02bb95f0 d9040000 00000000 fe334863 91d182d0 .........3Hc....
│ │ │ -  0x02bb9600 36132990 73386544 5e8e6801 00000000 6.).s8eD^.h.....
│ │ │    0x02bb9610 0a000000 00000000 00000000 00000000 ................
│ │ │    0x02bb9620 00000000 00000000 00000000 00000000 ................
│ │ │    0x02bb9630 00000000 00000000 2a5a6901 00000000 ........*Zi.....
│ │ │    0x02bb9640 12000000 00000000 46d27e01 00000000 ........F.~.....
│ │ │    0x02bb9650 2e610000 00000000 0dad8749 a51bb4a7 .a.........I....
│ │ │    0x02bb9660 82faef36 78315ca0 b2046901 00000000 ...6x1\...i.....
│ │ │    0x02bb9670 0f000000 00000000 53dd7201 00000000 ........S.r.....
│ │ │ @@ -1391302,19 +1391302,19 @@
│ │ │    0x02bbac30 21000000 00000000 c10a7001 00000000 !.........p.....
│ │ │    0x02bbac40 e9000000 00000000 88c3aa0a ac7a36a0 .............z6.
│ │ │    0x02bbac50 fbe6d2fa db9a2f94 7ba86b01 00000000 ....../.{.k.....
│ │ │    0x02bbac60 23000000 00000000 0f077401 00000000 #.........t.....
│ │ │    0x02bbac70 4e390000 00000000 f304565d d45dc535 N9........V].].5
│ │ │    0x02bbac80 6dd6f3d7 36d8d7fd 44386a01 00000000 m...6...D8j.....
│ │ │    0x02bbac90 19000000 00000000 0ceec201 00000000 ................
│ │ │ +  0x02bbaca0 38d10800 00000000 1714dd9a ffc7306d 8.............0m
│ │ │ +  0x02bbacb0 84a22d3f 1a328208 7cc56a01 00000000 ..-?.2..|.j.....
│ │ │ -  0x02bbaca0 38d10800 00000000 16ff1aac 7c60099f 8...........|`..
│ │ │ -  0x02bbacb0 b93a90ca cea5afe4 7cc56a01 00000000 .:......|.j.....
│ │ │    0x02bbacc0 1d000000 00000000 e041f201 00000000 .........A......
│ │ │ +  0x02bbacd0 bf762200 00000000 09f87a12 aba246ba .v".......z...F.
│ │ │ +  0x02bbace0 12725d38 04821622 9ea86b01 00000000 .r]8..."..k.....
│ │ │ -  0x02bbacd0 bf762200 00000000 12538b65 22673c19 .v"......S.e"g<.
│ │ │ -  0x02bbace0 f37bd66c 0c37cd3c 9ea86b01 00000000 .{.l.7.<..k.....
│ │ │    0x02bbacf0 23000000 00000000 9fb81402 00000000 #...............
│ │ │    0x02bbad00 e6e82500 00000000 91d3d0d4 82dd362f ..%...........6/
│ │ │    0x02bbad10 dca263af baf55186 71306c01 00000000 ..c...Q.q0l.....
│ │ │    0x02bbad20 27000000 00000000 85a13a02 00000000 '.........:.....
│ │ │    0x02bbad30 d5207d00 00000000 eceafd21 93dc21a8 . }........!..!.
│ │ │    0x02bbad40 0396db26 661c71af 6fd76901 00000000 ...&f.q.o.i.....
│ │ │    0x02bbad50 16000000 00000000 088d9601 00000000 ................
```
### Notify maintainers

@errnoh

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
GitHub: https://github.com/NixOS/nixpkgs/issues/605788
