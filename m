From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: lilipod
Date: Tue, 22 Dec 2026 02:03:10 +0000
Message-ID: <605814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/605814
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

ae4541ea869b892618dc1ab851f5559c833a22ff

### Introduction

Building **lilipod** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A lilipod && nix-build '<nixpkgs>' -A lilipod --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#lilipod && nix build nixpkgs#lilipod --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A lilipod)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#lilipod)
```
### Diffoscope log
```console
--- /nix/store/wlx0c1bj8xzprrrn8ymq160r2p133px7-lilipod-0.0.3
+++ /nix/store/wlx0c1bj8xzprrrn8ymq160r2p133px7-lilipod-0.0.3.check
│   --- /nix/store/wlx0c1bj8xzprrrn8ymq160r2p133px7-lilipod-0.0.3/bin
├── +++ /nix/store/wlx0c1bj8xzprrrn8ymq160r2p133px7-lilipod-0.0.3.check/bin
│ │   --- /nix/store/wlx0c1bj8xzprrrn8ymq160r2p133px7-lilipod-0.0.3/bin/lilipod
│ ├── +++ /nix/store/wlx0c1bj8xzprrrn8ymq160r2p133px7-lilipod-0.0.3.check/bin/lilipod
│ │ ├── readelf --wide --file-header {}
│ │ │ @@ -6,15 +6,15 @@
│ │ │    OS/ABI:                            UNIX - System V
│ │ │    ABI Version:                       0
│ │ │    Type:                              EXEC (Executable file)
│ │ │    Machine:                           Advanced Micro Devices X86-64
│ │ │    Version:                           0x1
│ │ │    Entry point address:               0x493dc0
│ │ │    Start of program headers:          64 (bytes into file)
│ │ │ +  Start of section headers:          12007320 (bytes into file)
│ │ │ -  Start of section headers:          12007352 (bytes into file)
│ │ │    Flags:                             0x0
│ │ │    Size of this header:               64 (bytes)
│ │ │    Size of program headers:           56 (bytes)
│ │ │    Number of program headers:         6
│ │ │    Size of section headers:           64 (bytes)
│ │ │    Number of section headers:         16
│ │ │    Section header string table index: 15
│ │ ├── readelf --wide --program-header {}
│ │ │ @@ -5,15 +5,15 @@
│ │ │
│ │ │  Program Headers:
│ │ │    Type           Offset   VirtAddr           PhysAddr           FileSiz  MemSiz   Flg Align
│ │ │    PHDR           0x000040 0x0000000000400040 0x0000000000400040 0x000150 0x000150 R   0x1000
│ │ │    NOTE           0x000f78 0x0000000000400f78 0x0000000000400f78 0x000064 0x000064 R   0x4
│ │ │    LOAD           0x000000 0x0000000000400000 0x0000000000400000 0x4d44f1 0x4d44f1 R E 0x1000
│ │ │    LOAD           0x4d5000 0x00000000008d5000 0x00000000008d5000 0x5285a0 0x5285a0 R   0x1000
│ │ │ +  LOAD           0x9fe000 0x0000000000dfe000 0x0000000000dfe000 0x1756f2 0x21be358 RW  0x1000
│ │ │ -  LOAD           0x9fe000 0x0000000000dfe000 0x0000000000dfe000 0x175712 0x21be378 RW  0x1000
│ │ │    GNU_STACK      0x000000 0x0000000000000000 0x0000000000000000 0x000000 0x000000 RW  0x8
│ │ │
│ │ │   Section to Segment mapping:
│ │ │    Segment Sections...
│ │ │     00
│ │ │     01     .note.go.buildid
│ │ │     02     .note.go.buildid .note.gnu.build-id .text
│ │ ├── readelf --wide --sections {}
│ │ │ @@ -1,25 +1,25 @@
│ │ │ +There are 16 section headers, starting at offset 0xb73798:
│ │ │ -There are 16 section headers, starting at offset 0xb737b8:
│ │ │
│ │ │  Section Headers:
│ │ │    [Nr] Name              Type            Address          Off    Size   ES Flg Lk Inf Al
│ │ │    [ 0]                   NULL            0000000000000000 000000 000000 00      0   0  0
│ │ │    [ 1] .note.go.buildid  NOTE            0000000000400f78 000f78 000064 00   A  0   0  4
│ │ │    [ 2] .note.gnu.build-id NOTE            0000000000400fdc 000fdc 000024 00   A  0   0  4
│ │ │    [ 3] .text             PROGBITS        0000000000401000 001000 4d34f1 00  AX  0   0 64
│ │ │    [ 4] .rodata           PROGBITS        00000000008d5000 4d5000 062159 00   A  0   0 32
│ │ │    [ 5] .gopclntab        PROGBITS        0000000000937160 537160 3d2c85 00   A  0   0  8
│ │ │    [ 6] .go.type          PROGBITS        0000000000d09df0 909df0 0f2300 00   A  0   0 16
│ │ │    [ 7] .go.func          PROGBITS        0000000000dfc0f0 9fc0f0 0014b0 00   A  0   0  8
│ │ │    [ 8] .go.buildinfo     PROGBITS        0000000000dfe000 9fe000 000740 00  WA  0   0 16
│ │ │    [ 9] .go.fipsinfo      PROGBITS        0000000000dfe740 9fe740 000078 00  WA  0   0 32
│ │ │    [10] .go.module        PROGBITS        0000000000dfe7c0 9fe7c0 000238 00  WA  0   0 32
│ │ │ +  [11] .noptrdata        PROGBITS        0000000000dfea00 9fea00 15d161 00  WA  0   0 32
│ │ │ +  [12] .data             PROGBITS        0000000000f5bb80 b5bb80 017b72 00  WA  0   0 32
│ │ │ +  [13] .bss              NOBITS          0000000000f73700 b736f2 025158 00  WA  0   0 32
│ │ │ +  [14] .noptrbss         NOBITS          0000000000f98860 b736f2 2023af8 00  WA  0   0 32
│ │ │ +  [15] .shstrtab         STRTAB          0000000000000000 b736f2 0000a0 00      0   0  1
│ │ │ -  [11] .noptrdata        PROGBITS        0000000000dfea00 9fea00 15d181 00  WA  0   0 32
│ │ │ -  [12] .data             PROGBITS        0000000000f5bba0 b5bba0 017b72 00  WA  0   0 32
│ │ │ -  [13] .bss              NOBITS          0000000000f73720 b73712 025158 00  WA  0   0 32
│ │ │ -  [14] .noptrbss         NOBITS          0000000000f98880 b73712 2023af8 00  WA  0   0 32
│ │ │ -  [15] .shstrtab         STRTAB          0000000000000000 b73712 0000a0 00      0   0  1
│ │ │  Key to Flags:
│ │ │    W (write), A (alloc), X (execute), M (merge), S (strings), I (info),
│ │ │    L (link order), O (extra OS processing required), G (group), T (TLS),
│ │ │    C (compressed), x (unknown), o (OS specific), E (exclude),
│ │ │    D (mbind), l (large), p (processor specific)
│ │ ├── readelf --wide --notes {}
│ │ │ @@ -1,8 +1,8 @@
│ │ │
│ │ │  Displaying notes found in: .note.go.buildid
│ │ │    Owner                Data size         Description
│ │ │ +  Go                   0x00000053        GO BUILDID         description data: 70 74 58 5f 7a 67 62 7a 70 47 75 69 45 70 32 6f 32 73 70 52 2f 6b 70 42 74 6c 34 41 54 56 65 31 76 39 30 30 39 70 52 47 7a 2f 51 5f 30 39 50 64 5f 74 4a 4a 32 31 76 56 43 72 6a 2d 62 35 2f 6d 79 35 52 49 5a 38 5f 39 7a 30 77 43 4a 67 73 35 7a 69 64
│ │ │ -  Go                   0x00000053        GO BUILDID         description data: 64 7a 38 6e 45 6f 44 36 33 58 56 42 65 36 67 42 69 41 34 4a 2f 69 4e 5a 44 68 34 54 36 66 50 67 35 59 74 31 67 70 55 67 64 2f 37 6b 69 74 4a 39 59 71 4f 56 67 44 73 50 38 77 37 42 4c 56 2f 55 35 6b 52 5f 58 49 34 38 62 69 57 76 65 5f 73 64 79 5a 6f
│ │ │
│ │ │  Displaying notes found in: .note.gnu.build-id
│ │ │    Owner                Data size         Description
│ │ │ +  GNU                  0x00000014        NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: 14855958ee216ed00a28bc199b441bc3c05e1017
│ │ │ -  GNU                  0x00000014        NT_GNU_BUILD_ID (unique build ID bitstring)         Build ID: aef52aa11ba0096776cd6a2acc971423f79e4780
│ │ ├── strings --all --bytes=8 {}
│ │ │ @@ -1,8 +1,8 @@
│ │ │ +ptX_zgbzpGuiEp2o2spR/kpBtl4ATVe1v9009pRGz/Q_09Pd_tJJ21vVCrj-b5/my5RIZ8_9z0wCJgs5zid
│ │ │ -dz8nEoD63XVBe6gBiA4J/iNZDh4T6fPg5Yt1gpUgd/7kitJ9YqOVgDsP8w7BLV/U5kR_XI48biWve_sdyZo
│ │ │  UUUUUUUUH!
│ │ │  33333333H!
│ │ │  H H9K uLH
│ │ │  H(H9K(uBH
│ │ │  H88K8u-H
│ │ │  H@H9K@u#H
│ │ │  P H9S ukH
│ │ │ @@ -155,15 +155,15 @@
[...]
│ │ ├── objdump --line-numbers --disassemble --demangle --reloc --no-show-raw-insn --section=.text {}
│ │ │ @@ -460,16 +460,16 @@
│ │ │   int3
│ │ │   int3
│ │ │   int3
│ │ │   int3
│ │ │   push   %rbp
│ │ │   mov    %rsp,%rbp
│ │ │   movzbl %al,%ecx
│ │ │ + mov    0xb5dcca(%rip),%rdx        # 0xf5f218
│ │ │ + mov    0xb5dcbb(%rip),%rsi        # 0xf5f210
│ │ │ - mov    0xb5dcea(%rip),%rdx        # 0xf5f238
│ │ │ - mov    0xb5dcdb(%rip),%rsi        # 0xf5f230
│ │ │   cmp    %rcx,%rdx
│ │ │   jg     0x401568
│ │ │   test   %rdx,%rdx
│ │ │   jbe    0x401577
│ │ │   mov    (%rsi),%rax
│ │ │   mov    0x8(%rsi),%rbx
│ │ │   pop    %rbp
│ │ │ @@ -2421,16 +2421,16 @@
[...]
│ │ ├── readelf --wide --decompress --hex-dump=.go.type {}
│ │ │ @@ -14548,15 +14548,15 @@
│ │ │    0x00d42b00 d078d400 00000000 00000200 00000000 .x..............
│ │ │    0x00d42b10 00000800 00000000 00000000 00000000 ................
│ │ │    0x00d42b20 44a768cb 0a040411 3049d700 00000000 D.h.....0I......
│ │ │    0x00d42b30 38419100 00000000 80b90600 00000000 8A..............
│ │ │    0x00d42b40 e851d900 00000000 b87ed400 00000000 .Q.......~......
│ │ │    0x00d42b50 00000200 00000000 e03d0000 00000000 .........=......
│ │ │    0x00d42b60 e03d0000 00000000 bd286c85 1a080811 .=.......(l.....
│ │ │ +  0x00d42b70 005ed700 00000000 28c3fb02 00000000 .^......(.......
│ │ │ -  0x00d42b70 005ed700 00000000 48c3fb02 00000000 .^......H.......
│ │ │    0x00d42b80 62720700 00000000 78ddd900 00000000 br......x.......
│ │ │    0x00d42b90 8085d400 00000000 84000000 00000000 ................
│ │ │    0x00d42ba0 85000000 00000000 00000000 00000000 ................
│ │ │    0x00d42bb0 eddc7b71 0a010111 6055d700 00000000 ..{q....`U......
│ │ │    0x00d42bc0 38419100 00000000 3d650600 00000000 8A......=e......
│ │ │    0x00d42bd0 2851d900 00000000 20abd400 00000000 (Q...... .......
│ │ │    0x00d42be0 85000000 00000000 40040000 00000000 ........@.......
│ │ │ @@ -14845,24 +14845,24 @@
[...]
│ │ ├── readelf --wide --decompress --hex-dump=.go.fipsinfo {}
│ │ │ @@ -1,11 +1,11 @@
│ │ │
│ │ │  Hex dump of section '.go.fipsinfo':
│ │ │    0x00dfe740 ff20476f 20666970 73696e66 6f20ff00 . Go fipsinfo ..
│ │ │ +  0x00dfe750 22855d0d fa909136 86eb5427 1e8e5755 ".]....6..T'..WU
│ │ │ +  0x00dfe760 ae8191b5 84932ff2 dfc55a38 0fd05ecc ....../...Z8..^.
│ │ │ -  0x00dfe750 8c398507 875dd642 57c84207 14997dae .9...].BW.B...}.
│ │ │ -  0x00dfe760 240d997b 11543967 532489b4 f064e5a4 $..{.T9gS$...d..
│ │ │    0x00dfe770 40e7df00 00000000 40838600 00000000 @.......@.......
│ │ │    0x00dfe780 e0448d00 00000000 48649300 00000000 .D......Hd......
│ │ │ +  0x00dfe790 58719300 00000000 9936f400 00000000 Xq.......6......
│ │ │ +  0x00dfe7a0 60bbf500 00000000 f036f700 00000000 `........6......
│ │ │ +  0x00dfe7b0 f136f700 00000000                   .6......
│ │ │ -  0x00dfe790 58719300 00000000 c636f400 00000000 Xq.......6......
│ │ │ -  0x00dfe7a0 80bbf500 00000000 1037f700 00000000 .........7......
│ │ │ -  0x00dfe7b0 1137f700 00000000                   .7......
│ │ ├── readelf --wide --decompress --hex-dump=.go.module {}
│ │ │ @@ -8,20 +8,20 @@
│ │ │    0x00dfe810 b0fb9d00 00000000 20331600 00000000 ........ 3......
│ │ │    0x00dfe820 20331600 00000000 d02eb400 00000000  3..............
│ │ │    0x00dfe830 00fb1100 00000000 00fb1100 00000000 ................
│ │ │    0x00dfe840 d02eb400 00000000 8f300000 00000000 .........0......
│ │ │    0x00dfe850 8f300000 00000000 603dd000 00000000 .0......`=......
│ │ │    0x00dfe860 00104000 00000000 e1448d00 00000000 ..@......D......
│ │ │    0x00dfe870 00104000 00000000 f0448d00 00000000 ..@......D......
│ │ │ +  0x00dfe880 00eadf00 00000000 61bbf500 00000000 ........a.......
│ │ │ +  0x00dfe890 80bbf500 00000000 f236f700 00000000 .........6......
│ │ │ +  0x00dfe8a0 0037f700 00000000 5888f900 00000000 .7......X.......
│ │ │ +  0x00dfe8b0 6088f900 00000000 58c3fb02 00000000 `.......X.......
│ │ │ +  0x00dfe8c0 58c3fb02 00000000 58c3fb02 00000000 X.......X.......
│ │ │ +  0x00dfe8d0 58c3fb02 00000000 183a9100 00000000 X........:......
│ │ │ -  0x00dfe880 00eadf00 00000000 81bbf500 00000000 ................
│ │ │ -  0x00dfe890 a0bbf500 00000000 1237f700 00000000 .........7......
│ │ │ -  0x00dfe8a0 2037f700 00000000 7888f900 00000000  7......x.......
│ │ │ -  0x00dfe8b0 8088f900 00000000 78c3fb02 00000000 ........x.......
│ │ │ -  0x00dfe8c0 78c3fb02 00000000 78c3fb02 00000000 x.......x.......
│ │ │ -  0x00dfe8d0 78c3fb02 00000000 183a9100 00000000 x........:......
│ │ │    0x00dfe8e0 6e3f9100 00000000 f09dd000 00000000 n?..............
│ │ │    0x00dfe8f0 d8c70500 00000000 f0c0df00 00000000 ................
│ │ │    0x00dfe900 a8c30e00 00000000 585f0000 00000000 ........X_......
│ │ │    0x00dfe910 00508d00 00000000 d029c600 00000000 .P.......)......
│ │ │    0x00dfe920 e59dd000 00000000 b07b9100 00000000 .........{......
│ │ │    0x00dfe930 01000000 00000000 01000000 00000000 ................
│ │ │    0x00dfe940 00000000 00000000 00000000 00000000 ................
│ │ ├── readelf --wide --decompress --hex-dump=.noptrdata {}
│ │ │ @@ -34478,54895 +34478,54893 @@
│ │ │    0x00e854b0 11000000 00000000 00010e00 00000000 ................
│ │ │    0x00e854c0 ef010e00 00000000 26000000 00000000 ........&.......
│ │ │    0x00e854d0 16000000 00000000 00000f00 00000000 ................
│ │ │    0x00e854e0 fdff0f00 00000000 00000000 00000000 ................
│ │ │    0x00e854f0 1e000000 00000000 00001000 00000000 ................
│ │ │    0x00e85500 fdff1000 00000000 00000000 00000000 ................
│ │ │    0x00e85510 1e000000 00000000 1f8b0800 00000000 ................
│ │ │ +  0x00e85520 0003ec3b 6b785445 96b73bdd c905d2b9 ...;kxTE..;.....
│ │ │ +  0x00e85530 0d249000 9974d616 c328da4d c247c780 .$...t...(.M.G..
│ │ │ +  0x00e85540 76204075 e8640244 0c12d608 18232004 v @u.d.D.....# .
│ │ │ +  0x00e85550 e8868888 c14e246d 73c7ec0e 3aae8f59 .....N$ms...:..Y
│ │ │ +  0x00e85560 0766d5d9 5141c70d 20309326 8c21a0c3 .f..QA.. 0.&.!..
│ │ │ +  0x00e85570 6bd7073a 8a2852b1 9d1dc019 5e417ace k..:.(R.....^Az.
│ │ │ +  0x00e85580 a9bab75f 741afcf8 e6c7eec7 fdbea46e ..._t..........n
│ │ │ +  0x00e85590 9d579d53 e754d539 75937ad7 c3c23ffa .W.S.T.9u.z...?.
│ │ │ +  0x00e855a0 b1c03366 f4686cad 63465b58 df5a50c0 ..3f.hl.cF[X.ZP.
│ │ │ +  0x00e855b0 e1a3f22d a30a2c82 7574be75 54fee8fc ...-..,.ut.uT...
│ │ │ +  0x00e855c0 020bd059 add68231 82c9f20f d70c1ef7 ...Y...1........
│ │ │ +  0x00e855d0 32d77d4b 4d2661d1 830d7316 ceeb9dee 2.}KM&a...s.....
│ │ │ +  0x00e855e0 4af8ffa3 cf63139d 93b41a4d a8af15ee J....c.....M....
│ │ │ +  0x00e855f0 10b067ff 2b617dbb 026f0d93 00cc2624 ..g.+a}..o....&$
│ │ │ +  0x00e85600 c36fa320 412b08ba 083abbf2 a6b6150a .o. A+...:......
[...]
│ │ │ -  0x00f5ba80 d83af052 a59c84db c0354e02 e9dbe8c7 .:.R.....5N.....
│ │ │ -  0x00f5ba90 89c7c3cf acbba2a1 62f2269c 7d3e73bf ........b.&.}>s.
│ │ │ -  0x00f5baa0 234844b8 f5fb2f88 3b48f86b 884e22b7 #HD.../.;H.k.N".
│ │ │ -  0x00f5bab0 40f6be65 8b3b0253 cdf8d5d4 91ecbfaa @..e.;.S........
│ │ │ -  0x00f5bac0 bda19e07 10150ea4 265d5dd0 dcadd91a ........&]].....
│ │ │ -  0x00f5bad0 4f8de613 ab2e3fdb 3f800f64 e21aff1c O.....?.?..d....
│ │ │ -  0x00f5bae0 17e1ced4 49b7e7e0 09d93640 5b279f8e ....I.....6@['..
│ │ │ -  0x00f5baf0 384c4d8f 1de334ce fc3051d7 697fb322 8LM...4..0Q.i.."
│ │ │ -  0x00f5bb00 044601b4 fdf1e083 78504189 1999cea8 .F......xPA.....
│ │ │ -  0x00f5bb10 fe2e7941 755b3782 5b51d497 5cbf594f ..yAu[7.[Q..\.YO
│ │ │ -  0x00f5bb20 7d273a92 4f324fac 06340f65 7d9bbcd9 }':.O2O..4.e}...
│ │ │ -  0x00f5bb30 51bc398a d187fac6 8f10cc5c 30855882 Q.9........\0.X.
│ │ │ -  0x00f5bb40 34c6e482 9f3ced5c f864443a 1483fb8e 4....<.\.dD:....
│ │ │ -  0x00f5bb50 25ca1d7a 1b3806e7 2b412a5a 3c5ad16c %..z.8..+A*Z<Z.l
│ │ │ -  0x00f5bb60 b58fcdbf fda84793 22cd546e ef2edb31 ......G.".Tn...1
│ │ │ -  0x00f5bb70 2f93d8f8 1eb1aec4 af114434 edc1e711 /.........D4....
│ │ │ -  0x00f5bb80 00                                  .
│ │ ├── readelf --wide --decompress --hex-dump=.data {}
│ │ │ @@ -1,640 +1,642 @@
│ │ │
│ │ │  Hex dump of section '.data':
│ │ │ +  0x00f5bb80 30c1df00 00000000 38c1df00 00000000 0.......8.......
│ │ │ +  0x00f5bb90 008ef900 00000000 e08af600 00000000 ................
│ │ │ +  0x00f5bba0 205bf700 00000000 c03ef700 00000000  [.......>......
│ │ │ +  0x00f5bbb0 48f1f500 00000000 e026f700 00000000 H........&......
│ │ │ +  0x00f5bbc0 60f1f500 00000000 a8c4df00 00000000 `...............
│ │ │ +  0x00f5bbd0 78f1f500 00000000 90c3df00 00000000 x...............
│ │ │ +  0x00f5bbe0 903ef600 00000000 90c8df00 00000000 .>..............
│ │ │ +  0x00f5bbf0 b8c8df00 00000000 c0c8df00 00000000 ................
│ │ │ +  0x00f5bc00 98c8df00 00000000 c8c8df00 00000000 ................
│ │ │ +  0x00f5bc10 a848f600 00000000 e048f600 00000000 .H.......H......
│ │ │ +  0x00f5bc20 1849f600 00000000 5049f600 00000000 .I......PI......
│ │ │ +  0x00f5bc30 8849f600 00000000 604cf600 00000000 .I......`L......
│ │ │ +  0x00f5bc40 604cf600 00000000 f849f600 00000000 `L.......I......
│ │ │ +  0x00f5bc50 c049f600 00000000 c049f600 00000000 .I.......I......
│ │ │ +  0x00f5bc60 684af600 00000000 a04af600 00000000 hJ.......J......
│ │ │ +  0x00f5bc70 304af600 00000000 484bf600 00000000 0J......HK......
│ │ │ +  0x00f5bc80 804bf600 00000000 b84bf600 00000000 .K.......K......
│ │ │ +  0x00f5bc90 f04bf600 00000000 984cf600 00000000 .K.......L......
│ │ │ +  0x00f5bca0 d04cf600 00000000 284cf600 00000000 .L......(L......
│ │ │ +  0x00f5bcb0 284cf600 00000000 7048f600 00000000 (L......pH......
│ │ │ +  0x00f5bcc0 404df600 00000000 784df600 00000000 @M......xM......
│ │ │ +  0x00f5bcd0 b04df600 00000000 e84df600 00000000 .M.......M......
│ │ │ +  0x00f5bce0 204ef600 00000000 584ef600 00000000  N......XN......
│ │ │ +  0x00f5bcf0 904ef600 00000000 084df600 00000000 .N.......M......
│ │ │ +  0x00f5bd00 004ff600 00000000 384ff600 00000000 .O......8O......
│ │ │ +  0x00f5bd10 704ff600 00000000 a84ff600 00000000 pO.......O......
│ │ │ +  0x00f5bd20 e04ff600 00000000 c84ef600 00000000 .O.......N......
│ │ │ +  0x00f5bd30 d84af600 00000000 104bf600 00000000 .J.......K......
│ │ │ +  0x00f5bd40 1850f600 00000000 5050f600 00000000 .P......PP......
│ │ │ +  0x00f5bd50 8850f600 00000000 c050f600 00000000 .P.......P......
[...]
│ │ │ +  0x00f736f0 0000                                ..
│ │ │ -  0x00f736f0 00000000 00000000 00000000 00000000 ................
│ │ │ -  0x00f73700 00000000 00000000 00000000 00000000 ................
│ │ │ -  0x00f73710 0000                                ..
│ │ ├── stat {}
│ │ │ @@ -1,7 +1,7 @@
│ │ │
│ │ │ +  Size: 12008344         Blocks: 10994      IO Block: 131072 regular file
│ │ │ -  Size: 12008376         Blocks: 10994      IO Block: 131072 regular file
│ │ │  Device: 0,34     Access: (0555/-r-xr-xr-x)  Uid: (    0/    root)   Gid: (    0/    root)
│ │ │
│ │ │  Modify: 1970-01-01 00:00:01.000000000 +0000
```
### Notify maintainers

@Aleksanaa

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
GitHub: https://github.com/NixOS/nixpkgs/issues/605814
