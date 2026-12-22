From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: sshwifty
Date: Tue, 22 Dec 2026 21:01:22 +0000
Message-ID: <606139@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/606139
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

ae4541ea869b892618dc1ab851f5559c833a22ff

### Introduction

Building **sshwifty** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A sshwifty && nix-build '<nixpkgs>' -A sshwifty --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#sshwifty && nix build nixpkgs#sshwifty --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A sshwifty)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#sshwifty)
```
### Diffoscope log
```console
--- /nix/store/mjwjkn4978fif5xinlc1ayrajkvf1lcy-sshwifty-0.4.13-beta-release
+++ /nix/store/mjwjkn4978fif5xinlc1ayrajkvf1lcy-sshwifty-0.4.13-beta-release.check
│   --- /nix/store/mjwjkn4978fif5xinlc1ayrajkvf1lcy-sshwifty-0.4.13-beta-release/bin
├── +++ /nix/store/mjwjkn4978fif5xinlc1ayrajkvf1lcy-sshwifty-0.4.13-beta-release.check/bin
│ │   --- /nix/store/mjwjkn4978fif5xinlc1ayrajkvf1lcy-sshwifty-0.4.13-beta-release/bin/sshwifty
│ ├── +++ /nix/store/mjwjkn4978fif5xinlc1ayrajkvf1lcy-sshwifty-0.4.13-beta-release.check/bin/sshwifty
│ │ ├── strings --all --bytes=8 {}
[snip]
│ │ │  Content-Type: text/plain; charset=utf-8
│ │ │  Connection: close
│ │ │  431 Request Header Fields Too LargeanyExtendedKeyUsageserverAuthclientAuthcodeSigningemailProtectionipsecEndSystemipsecTunnelipsecUsertimeStampingOCSPSigningmsSGCnsSGCmsCodeCommsKernelCode68647976601306097149819007990813932172694353001433054093944634591855431833976560521225596406614545549772963113914808580371219879997166438125740282911150571516864797660130609714981900799081393217269435300143305409394463459185543183397655394245057746333217197532963996371363321113864768612440380340372808892707005449x509: ML-DSA private keys with both seed and expanded key are not supported, use e.g. "openssl pkey -provparam ml-dsa.output_formats=seed-only" to convert to a seed-only keyhttp2: TLSConfig.CipherSuites is missing an HTTP/2-required AES_128_GCM_SHA256 cipher (need at least one of TLS_ECDHE_RSA_WITH_AES_128_GCM_SHA256 or TLS_ECDHE_ECDSA_WITH_AES_128_GCM_SHA256)00010203040506070809101112131415161718192021222324252627282930313233343536373839404142434445464748495051525354555657585960616263646566676869707172737475767778798081828384858687888990919293949596979899/*!
│ │ │   * Vue.js v2.7.16
│ │ │   * (c) 2014-2023 Evan You
│ │ │   * Released under the MIT License.
│ │ │ +/*! This file is a part of Sshwifty. Automatically generated at 20:16:36 GMT+0000 (Coordinated Universal Time), DO NOT MODIFIY */
│ │ │ -/*! This file is a part of Sshwifty. Automatically generated at 05:27:30 GMT+0000 (Coordinated Universal Time), DO NOT MODIFIY */
│ │ │  FFFFFFFFFFFFFFFFC90FDAA22168C234C4C6628B80DC1CD129024E088A67CC74020BBEA63B139B22514A08798E3404DDEF9519B3CD3A431B302B0A6DF25F14374FE1356D6D51C245E485B576625E7EC6F44C42E9A637ED6B0BFF5CB6F406B7EDEE386BFB5A899FA5AE9F24117C4B1FE649286651ECE65381FFFFFFFFFFFFFFFF
│ │ │    "version": "0.0.0",
│ │ │    "api_version": 1,
│ │ │    "layout": {
│ │ │      "logo": "yandex-browser-50x50.png",
│ │ │      "color": "#333",
│ │ │      "show_title": true
│ │ │ +/*! This file is a part of Sshwifty. Automatically generated at 20:16:36 GMT+0000 (Coordinated Universal Time), DO NOT MODIFIY */
│ │ │ -/*! This file is a part of Sshwifty. Automatically generated at 05:27:30 GMT+0000 (Coordinated Universal Time), DO NOT MODIFIY */
│ │ │   * Copyright (c) 2014-2024 The xterm.js authors. All rights reserved.
│ │ │   * @license MIT
│ │ │   * Copyright (c) 2012-2013, Christopher Jeffrey (MIT License)
│ │ │   * @license MIT
│ │ │   * Originally forked from (with the author's permission):
│ │ │   *   Fabrice Bellard's javascript vt100 for jslinux:
│ │ │   *   http://bellard.org/jslinux/
│ │ │ @@ -732,15 +732,15 @@
│ │ │  </browserconfig>
│ │ │  &P8~EiU5eg
│ │ │  pgZKJ6..
│ │ │  FFFFFFFFFFFFFFFFC90FDAA22168C234C4C6628B80DC1CD129024E088A67CC74020BBEA63B139B22514A08798E3404DDEF9519B3CD3A431B302B0A6DF25F14374FE1356D6D51C245E485B576625E7EC6F44C42E9A637ED6B0BFF5CB6F406B7EDEE386BFB5A899FA5AE9F24117C4B1FE649286651ECE45B3DC2007CB8A163BF0598DA48361C55D39A69163FA8FD24CF5F83655D23DCA3AD961C62F356208552BB9ED529077096966D670C354E4ABC9804F1746C08CA18217C32905E462E36CE3BE39E772C180E86039B2783A2EC07A28FB5C55DF06F4C52C9DE2BCBF6955817183995497CEA956AE515D2261898FA051015728E5A8AAAC42DAD33170D04507A33A85521ABDF1CBA64ECFB850458DBEF0A8AEA71575D060C7DB3970F85A6E1E4C7ABF5AE8CDB0933D71E8C94E04A25619DCEE3D2261AD2EE6BF12FFA06D98A0864D87602733EC86A64521F2B18177B200CBBE117577A615D6C770988C0BAD946E208E24FA074E5AB3143DB5BFCE0FD108E4B82D120A93AD2CAFFFFFFFFFFFFFFFF/*!
│ │ │   * The buffer module from node.js, for the browser.
│ │ │   * @author   Feross Aboukhadijeh <https://feross.org>
│ │ │   * @license  MIT
│ │ │ +/*! This file is a part of Sshwifty. Automatically generated at 20:16:36 GMT+0000 (Coordinated Universal Time), DO NOT MODIFIY */
[snip]
│ │ ├── objdump --line-numbers --disassemble --demangle --reloc --no-show-raw-insn --section=.text {}
│ │ │ @@ -897506,15 +897506,15 @@
│ │ │  	cmp    0x10(%r14),%rsp
│ │ │  	jbe    75aa06 <crosscall2@@Base+0x252566>
│ │ │  	push   %rbp
│ │ │  	mov    %rsp,%rbp
│ │ │  	sub    $0x38,%rsp
│ │ │  	lea    0xa6222(%rip),%rax
│ │ │  	mov    $0x1d,%ebx
│ │ │ +	lea    0xa68ff(%rip),%rcx        
│ │ │ -	lea    0xa68e2(%rip),%rcx        
│ │ │  	mov    %ebx,%edi
│ │ │  	call   4a5900 <_cgo_topofstack@@Base+0x16500>
│ │ │  	test   %rdi,%rdi
│ │ │  	jne    75a9f5 <crosscall2@@Base+0x252555>
│ │ │  	mov    %rbx,0x28(%rsp)
│ │ │  	mov    %rcx,0x30(%rsp)
│ │ │  	mov    %rax,0x20(%rsp)
│ │ │ @@ -897567,15 +897567,15 @@
│ │ │  	cmp    0x10(%r14),%rsp
│ │ │  	jbe    75aad0 <crosscall2@@Base+0x252630>
│ │ │  	push   %rbp
│ │ │  	mov    %rsp,%rbp
│ │ │  	sub    $0x38,%rsp
│ │ │  	lea    0xa6142(%rip),%rax
│ │ │  	mov    $0x1d,%ebx
│ │ │ +	lea    0xa681f(%rip),%rcx        
│ │ │ -	lea    0xa6802(%rip),%rcx        
│ │ │  	mov    %ebx,%edi
│ │ │  	call   4a5900 <_cgo_topofstack@@Base+0x16500>
│ │ │  	test   %rdi,%rdi
│ │ │  	jne    75aac3 <crosscall2@@Base+0x252623>
│ │ │  	mov    %rbx,0x28(%rsp)
│ │ │  	mov    %rcx,0x30(%rsp)
│ │ │  	mov    %rax,0x20(%rsp)
│ │ │ @@ -897615,15 +897615,15 @@
[snip]
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -4384,18 +4384,18 @@
│ │ │    0x008011d0 696f6e50 726f7879 20417574 68656e74 ionProxy Authent
│ │ │    0x008011e0 69636174 696f6e20 52657175 69726564 ication Required
│ │ │    0x008011f0 556e6176 61696c61 626c6520 466f7220 Unavailable For
│ │ │    0x00801200 4c656761 6c205265 61736f6e 73627566 Legal Reasonsbuf
│ │ │    0x00801210 696f2e53 63616e6e 65723a20 746f6b65 io.Scanner: toke
│ │ │    0x00801220 6e20746f 6f206c6f 6e676372 7970746f n too longcrypto
│ │ │    0x00801230 2f616573 3a20696e 76616c69 64206b65 /aes: invalid ke
│ │ │ +  0x00801240 79207369 7a652054 75652c20 32322044 y size Tue, 22 D
│ │ │ +  0x00801250 65632032 30323620 32303a31 373a3035 ec 2026 20:17:05
│ │ │ +  0x00801260 20555443 5475652c 20323220 44656320  UTCTue, 22 Dec 
│ │ │ +  0x00801270 32303236 2032303a 31373a30 36205554 2026 20:17:06 UT
│ │ │ -  0x00801240 79207369 7a652053 61742c20 30352044 y size Sat, 05 D
│ │ │ -  0x00801250 65632032 30323620 30353a32 373a3534 ec 2026 05:27:54
│ │ │ -  0x00801260 20555443 5361742c 20303520 44656320  UTCSat, 05 Dec 
│ │ │ -  0x00801270 32303236 2030353a 32373a35 35205554 2026 05:27:55 UT
│ │ │    0x00801280 43726566 6c656374 3a204b65 79206f66 Creflect: Key of
│ │ │    0x00801290 206e6f6e 2d6d6170 20747970 65202063  non-map type  c
│ │ │    0x008012a0 616e6e6f 74206265 20636f6e 76657274 annot be convert
│ │ │    0x008012b0 65642074 6f207479 70652065 7865633a ed to type exec:
│ │ │    0x008012c0 20576169 74207761 7320616c 72656164  Wait was alread
│ │ │    0x008012d0 79206361 6c6c6564 756e6b6e 6f776e20 y calledunknown
│ │ │    0x008012e0 63657274 69666963 61746520 61757468 certificate auth
│ │ │ @@ -9921,16 +9921,16 @@
[snip]
│ │ │ @@ -22323,299 +22323,299 @@
│ │ │    0x00847300 303b706f 73697469 6f6e3a72 656c6174 0;position:relat
│ │ │    0x00847310 6976653b 77696474 683a3130 30257d0a ive;width:100%}.
│ │ │    0x00847320 2f2a2320 736f7572 63654d61 7070696e /*# sourceMappin
│ │ │    0x00847330 6755524c 3d617070 2d643163 39346638 gURL=app-d1c94f8
│ │ │    0x00847340 632d3032 61383033 33382e63 73732e6d c-02a80338.css.m
│ │ │    0x00847350 61702a2f 1f8b0800 00000000 02ffcc7a ap*/...........z
│ │ │    0x00847360 6d73a2ca d6f6f7e7 57f89ca9 5335b3cf ms......W...S5..
│ │ │ +  0x00847370 36bb7931 895a67ea 76c438a4 e8768c18 6.y1.Zg.v.8..v..
│ │ │ -  0x00847370 36bbe525 895a67ea 76c438a4 e8768c18 6..%.Zg.v.8..v..
│ │ │    0x00847380 83df1010 6911285e 22909aff 7ed76a50 ....i.(^"...~.jP
│ │ │    0x00847390 c1106766 cfec7bef 994a40e8 5eeb5aab ..gf..{..J@.^.Z.
│ │ │    0x008473a0 d7cbd56d fef8edff b7d48d13 b5d68e6b ...m...........k
│ │ │    0x008473b0 b59ca8a5 b7023d8c 5bfeba35 8b367b67 ......=.[..5.6{g
│ │ │    0x008473c0 1d6757ad 4112fb3b 3d760cdd 75b3966d .gW.A..;=v..u..m
│ │ │ +  0x008473d0 7956a8c7 96d9d2e3 168f7adc 754fb86e yV........z.uO.n
│ │ │ +  0x008473e0 8db1fa1f 84106abd 1ffa7e68 3a1e1b31 ......j...~h:..1
│ │ │ +  0x008473f0 f79c672b 8c74b7a5 3a3bebc3 ef2d69d2 ..g+.t..:;...-i.
│ │ │ +  0x00847400 2213b585 27927c27 6baddffe 7867f89e "...'.|'k...xg..
│ │ │ +  0x00847410 d78e623d 4ea29795 6e6cedd0 4f3cb3f7 ..b=N...nl..O<..
│ │ │ +  0x00847420 8ebf86ff 7dd38902 57cf7a9e ef597dd7 ....}...W.z..Y}.
│ │ │ +  0x00847430 5ac7bdee 7590f663 3fe88928 48fb7bc7 Z...u..c?..(H.{.
│ │ │ +  0x00847440 8c37bd0e 82fbbced 78a695f6 baecdfd7 .7......x.......
│ │ │ +  0x00847450 aae8d6d5 def14c7f df5e87fa ce7ad9e9 ......L..^...z..
│ │ │ +  0x00847460 697b6339 f626ee19 ba6bbce7 107adeb4 i{c9.&...k...z..
│ │ │ +  0x00847470 da2d10f9 a1ef3f5b e1daf5f7 3d3d89fd .-....?[....==..
│ │ │ +  0x00847480 9a98deca 5afba1f5 c2800828 48bffecf ....Z......(H...
│ │ │ +  0x00847490 ce321dbd f51e2416 586eae6f 83f4c34b .2....$.Xn.o...K
│ │ │ +  0x008474a0 cd30369e 078c2153 ca9fa05f d6d1e582 .06...!S..._....
│ │ │ +  0x008474b0 f46bedf5 55e99197 836756ae 6f6cebc6 .k..U....gV.ol..
│ │ │ +  0x008474c0 6eb89a2b f5ce753f d04dd3f1 ec1ed709 n..+..u?.M......
│ │ │ +  0x008474d0 d256f10b e057a7b5 1d6fedbf 9ab8f6bd .V...W...o......
│ │ │ +  0x008474e0 b81d39b9 d5bbea5a bbbeeb78 d6c175dc ..9....Z...x..u.
│ │ │ +  0x008474f0 55e72817 b58e92eb 70edd0b2 bc834db5 U.(.....p.....M.
│ │ │ +  0x00847500 05bebd69 18798e9d bfbde91b beeb87bd ...i.y..........
│ │ │ +  0x00847510 77d72bbd 69c26513 5e69c92c 1796b601 w.+.i.e.^i.,....
│ │ │ +  0x00847520 90a9a3a6 a1e7884c 1d1d10ad d7ebc619 .......L........
│ │ │ +  0x00847530 9721bdd2 e387ba67 5b4d9056 3742d3d0 .!.....g[M.V7B..
│ │ │ +  0x00847540 7348ab1b e14d48e5 8ccb905e e9092db3 sH...MH....^..-.
│ │ │ +  0x00847550 098f2ebc 1ef72ada 84b7c1c0 f06f849c ......*......o..
│ │ │ +  0x00847560 207cbdaa 8e30367a 187fbc32 fcc48bad  |...06z...2....
│ │ │ +  0x00847570 307ad9e9 a1ed78ed 951fc7fe ae07415c 0z....x.......A\
│ │ │ +  0x00847580 cfd732ad 3884fe7d 51d0f1ae 9e48fdb5 ..2.8..}Q....H..
│ │ │ +  0x00847590 ebeb710f 92af5fa8 623a5aa8 1f5b69dc ..q..._.b:Z..[i.
│ │ │ +  0x008475a0 d65dc7f6 7a860513 8fb5e73b 15b5ae3c .]..z......;...<
│ │ │ +  0x008475b0 a83da56f 6e6e6eaa b9756bed 8a8ffb22 .=.onnn..uk...."
│ │ │ +  0x008475c0 b76e10ea bb561c5b 613b0a74 83a56e90 .n...V.[a;.t..n.
│ │ │ +  0x008475d0 1620e250 f7a2b51f ee7a4910 58a1a147 . .P.....zI.X..G
│ │ │ +  0x008475e0 d6f72278 d6ddc47a 39e9e5ae 3a678a5d .."x...z9...:g.]
│ │ │ +  0x008475f0 f86d853f 24b01505 ba57917a 7563ed9a .m.?$....W.zuc..
│ │ │ +  0x00847600 05c0a55c c21e2a4a d09be35a f6cbda71 ...\..*J...Z...q
│ │ │ +  0x00847610 dda2f447 71e86fad 36941f43 0f7a2c5a ...Gq.o.6..C.z,Z
│ │ │ +  0x00847620 aa0fa9ef 78f5a765 35bea8e1 2ab742ff ....x..e5...*.B.
│ │ │ +  0x00847630 a598d07b 27e8f0bf 3e5fb83c df4a0327 ...{'...>_.<.J.'
│ │ │ +  0x00847640 b4cc3311 f5b26a5a 50ae6b45 a90bffeb ..3...jZP.kE....
│ │ │ +  0x00847650 3519354c 6a8ad622 3e994f2a 91fe7a6e 5.5Lj..">.O*..zn
│ │ │ +  0x00847660 01b47d52 fbd26eb3 d0835161 dc7b6789 ..}R..n...Qa.{g.
│ │ │ +  0x00847670 42f7b6db 3f3df583 debbaede 591bfa9b B...?=......Y...
│ │ │ +  0x00847680 e23ebe5e 925e12ba efbf43fd 87d63b5e .>.^.^....C...;^
│ │ │ +  0x00847690 bfae4b8e 437dbd76 8c974b8e 28c794f2 ..K.C}.v..K.(...
│ │ │ +  0x008476a0 1caf22f2 dc22c4df dee8b767 16a16beb .."..".....g..k.
│ │ │ +  0x008476b0 66757d59 e647fbe5 2d632ea8 bf605139 fu}Y.G..-c...`Q9
│ │ │ +  0x008476c0 dc4f2e2f c035cf5f 9fc13575 a1736d7c .O./.5._..5u.sm|
│ │ │ +  0x008476d0 43e877e3 ad036802 6cb87e64 bd184918 C.w...h.l.~d..I.
│ │ │ +  0x008476e0 f9612ff0 1d56d80a 92c26a2b 80e21953 .a/..V....j+...S
│ │ │ +  0x008476f0 88f555bb 2051b558 1604a14e d28ac9e8 ..U. Q.X...N....
│ │ │ +  0x00847700 9ca2898d 14ed24f4 6718da49 4a53d302 ......$.g..IJS..
│ │ │ +  0x00847710 84a545dd 8b8cad62 61f1e216 fdfb6b55 ..E....ba.....kU
│ │ │ +  0x00847720 fa5bdceb 34e2e0cf a2c677bb ddfe8fb9 .[..4.....w.....
│ │ │ +  0x00847730 169a6965 7243b37b 4de4500d 80eb44f1 ..ierC.{M.P...D.
│ │ │ +  0x00847740 47d7f978 e546717b 1feac1f9 e21e0540 G..x.Fq{.......@
│ │ │ +  0x00847750 5b3bd77f 98feb2f2 43d30a0f 9a61616b [;......C....aak
│ │ │ +  0x00847760 c3627d15 bdac5d2b 2d7aee71 3d368e69 .b}...]+-z.q=6.i
│ │ │ +  0x00847770 5adeaba1 20f16d9f 1cbc09f2 fa3e74bb Z... .m......>t.
│ │ │ +  0x00847780 38eb55b8 2558d90f fcc8891d dfeb8596 8.U.%X..........
│ │ │ +  0x00847790 abc7ceb3 d5a4a4a7 afa14696 a8619ae1 ..........F..a..
│ │ │ +  0x008477a0 7bb1e5c5 bd7fb5fe d5af377a c6afd149 {.........7z...I
│ │ │ +  0x008477b0 aebe8a7c 37892db6 2e3095b5 d9f29deb ...|7.-..0......
│ │ │ +  0x008477c0 b6aeb8a8 059d460f 2b6fda41 e8075618 ......F.+o.A..V.
│ │ │ +  0x008477d0 673d1631 bfc77ef0 7ba1bd0c 7bd404f3 g=.1..~.{...{...
│ │ │ +  0x008477e0 4a37c082 3ada2263 9ac72781 09fba9c3 J7..:."c..'.....
│ │ │ +  0x008477f0 844a70af d76be140 4482b471 b215867e .Jp..k.@D..q...~
│ │ │ +  0x00847800 d8307525 8adf98b9 d7430f16 a061ee2d .0u%.....C...a.-
│ │ │ +  0x00847810 ff8db9c0 ec1a26f2 b7abcb13 3f0297b8 ......&.....?...
│ │ │ +  0x00847820 8a9dd8b5 8e69e678 6cdb51ac db59ac15 .....i.xl.Q..Y..
│ │ │ +  0x00847830 94e8f8d0 725d2788 9ce81ba2 cbdb2c38 ....r]'.......,8
│ │ │ +  0x00847840 db93f07c bf8cfc50 379d24ea f12c860e ...|...P7.$..,..
│ │ │ +  0x00847850 6cb6df88 a84ae33a 0d3caecc e222f585 l....J.:.<..."..
│ │ │ +  0x00847860 6a0e0769 4bbcc4ea 9a8cb872 0cdfabd7 j..iK......r....
│ │ │ +  0x00847870 99f57a7d 7d16dda5 4e08a976 2d7d8e61 ..z}}...N..v-}.a
│ │ │ +  0x00847880 7e568980 c6be1daa 154dc70c e52e8caf ~V.......M......
│ │ │ +  0x00847890 ae62696d fbb4f5fd fa6ee3ef ac76999b .bim.....n...v..
│ │ │ +  0x008478a0 1faf2283 ede4ca6b 9b056c65 5ddaa572 .."....k..le]..r
│ │ │ +  0x008478b0 08d80a0e 567e500b 55fd7f03 feaf56b8 ....V~P.U.....V.
│ │ │ +  0x008478c0 ef5155fb d076ad67 cbbd84e1 a744f6bc .QU..v.g.....D..
│ │ │ +  0x008478d0 78d33636 8e6bbee7 bd0f0d0a d816ebcf x.66.k..........
│ │ │ +  0x008478e0 2928d3b5 09f52dff 9342bf8d fb86fbb3 )(....-..B......
│ │ │ +  0x008478f0 2ace3681 0789fced ea67247e 133177a3 *.6......g$~.1w.
│ │ │ -  0x008473d0 7956a8c7 96d9d2e3 16127bdc 4d8f47ad yV........{.M.G.
│ │ │ -  0x008473e0 3156ff83 1042adf7 43df0f4d c76323e6 1V...B..C..M.c#.
│ │ │ -  0x008473f0 9ef36c85 91eeb654 67677df8 bd254d5a ..l....Tgg}..%MZ
│ │ │ -  0x00847400 64a2b6f0 4492ef64 adf5db1f ef0cdff3 d...D..d........
│ │ │ -  0x00847410 da51acc7 49f4b2d2 8dad1dfa 8967f6de .Q..I........g..
│ │ │ -  0x00847420 71d7f0bf 6f3a51e0 ea59cff3 3dabef5a q...o:Q..Y..=..Z
│ │ │ -  0x00847430 ebb8d7bd 0ed27eec 073d0105 697fef98 ......~..=..i...
│ │ │ -  0x00847440 f1a62722 b8cfdb8e 675a69af cbfe7dad ..'"....gZi...}.
│ │ │ -  0x00847450 8a6e5ded 1dcff4f7 ed75a8ef ac979d9e .n]......u......
│ │ │ -  0x00847460 b6379663 6fe29ea1 bbc6fb0e 42cf9b56 .7.co.......B..V
│ │ │ -  0x00847470 bb05223f f4fd672b 5cbbfebe a727b15f .."?..g+\....'._
│ │ │ -  0x00847480 13d35b59 6b3fb45e 18101e05 e9d7ffd9 ..[Yk?.^........
│ │ │ -  0x00847490 59a6a3b7 de83c402 cbcdf56d 907e78a9 Y..........m.~x.
│ │ │ -  0x008474a0 19c6c673 8031644a b913f4cb 3aba9d20 ...s.1dJ....:.. 
│ │ │ -  0x008474b0 fd5a7b7d 557ae4e5 e09995eb 1bdbbab1 .Z{}Uz..........
│ │ │ -  0x008474c0 9b4ecd95 ba78dd0f 74d3743c bbd71183 .N...x..t.t<....
│ │ │ -  0x008474d0 b455fc02 f8d5696d c75bfbaf 26ae7d2f .U....im.[..&.}/
│ │ │ -  0x008474e0 6e474e6e f5aebad6 aeef3a9e 75705de7 nGNn......:.up].
│ │ │ -  0x008474f0 4a3cca45 ada3e43a 5c3bb42c ef60536d J<.E...:\;.,.`Sm
│ │ │ -  0x00847500 816f6f1a 469e63e7 6e6ffa86 effa61ef .oo.F.c.no....a.
│ │ │ -  0x00847510 ddf54a6f 9a70d984 575a32cb 85a56d00 ..Jo.p..WZ2...m.
│ │ │ -  0x00847520 64eaa869 e8392253 470744eb f5ba71c6 d..i.9"SG.D...q.
│ │ │ -  0x00847530 6548aff4 f8a1eed9 5613a4d5 0ddf34f4 eH......V.....4.
│ │ │ -  0x00847540 1cd2ea86 7f135239 e332a457 7a42cb6c ......R9.2.WzB.l
│ │ │ -  0x00847550 c2a3f3af c7bd8a36 fe6d3030 fc1b21c7 .......6.m00..!.
│ │ │ -  0x00847560 f35fafaa 238c8d1e c61faf0c 3ff1622b ._..#.......?.b+
│ │ │ -  0x00847570 8c5e767a 683b5e7b e5c7b1bf eb4110d7 .^vzh;^{.....A..
│ │ │ -  0x00847580 f3b54cab 0e42ffbe 28e87857 4fa4feda ..L..B..(.xWO...
│ │ │ -  0x00847590 f5f5b807 c9d72f54 311d2dd4 8fad346e ....../T1.-...4n
│ │ │ -  0x008475a0 ebae637b 3dc38289 c7daf39d 8a5a571e ..c{=........ZW.
│ │ │ -  0x008475b0 d49ed237 373737d5 dcbab576 c5c77d91 ...7777....v..}.
│ │ │ -  0x008475c0 5b3708f5 5d2b8ead b01d05ba c1523748 [7..]+.......R7H
│ │ │ -  0x008475d0 0b1071a8 7bd1da0f 77bd2408 acd0d023 ..q.{...w.$....#
│ │ │ -  0x008475e0 eb7b113c eb6e62bd 9cf476ae c433c52e .{.<.nb...v..3..
│ │ │ -  0x008475f0 fcb6c21f 12d88a02 ddab48bd bab176cd ..........H...v.
│ │ │ -  0x00847600 02e0522e 610f1525 e8cd712d fb65edb8 ..R.a..%..q-.e..
│ │ │ -  0x00847610 6e51faa3 38f4b756 1bca8fa1 073d162d nQ..8..V.....=.-
│ │ │ -  0x00847620 d587d477 bcfad3b2 1a5fd470 955ba1ff ...w....._.p.[..
│ │ │ -  0x00847630 524ce8bd e375f85f 9fcf5f9e 6fa58113 RL...u._.._.o...
│ │ │ -  0x00847640 5ae69988 7a59352d 28d7b5a2 d485fff5 Z...zY5-(.......
│ │ │ -  0x00847650 9a8c1a26 35456b11 9fcc2795 487f3db7 ...&5Ek...'.H.=.
│ │ │ -  0x00847660 00da3ea9 7d69b759 e8c1a830 eebdb304 ..>.}i.Y...0....
│ │ │ -  0x00847670 be7bdbed 9f9efa41 ef5d5717 d786fea6 .{.....A.]W.....
│ │ │ -  0x00847680 b88faf97 a49784ee fbef50ff a1f58ed3 ..........P.....
│ │ │ -  0x00847690 afeb92e3 505faf1d e3e59223 ca31a53c ....P_.....#.1.<
│ │ │ -  0x008476a0 c7ab883c b70871b7 37faed99 45e8daba ...<..q.7...E...
│ │ │ -  0x008476b0 595d5f96 f9d17e79 cb980bea 2f58540e Y]_...~y..../XT.
│ │ │ -  0x008476c0 f793cb0b 70cd71d7 67704d9d 17af8d6f ....p.q.gpM....o
│ │ │ -  0x008476d0 08fd6ebc 75004d80 0dd78fac 17230923 ..n.u.M......#.#
│ │ │ -  0x008476e0 3fec05be c30a5b41 52586d05 501c630a ?.....[ARXm.P.c.
│ │ │ -  0x008476f0 b1be6a17 24aa16cb 3ccfd749 5a31199d ..j.$...<..IZ1..
│ │ │ -  0x00847700 5334a191 a29d84fe 0c433b49 696a5a80 S4.......C;IijZ.
│ │ │ -  0x00847710 b0b4a87b 91b1552c 2c5edca2 7f7fad4a ...{..U,,^.....J
│ │ │ -  0x00847720 7f8b7b9d 461cfc59 d4f86eb7 dbff31d7 ..{.F..Y..n...1.
│ │ │ -  0x00847730 4233ad4c 6e6876af 891caa01 709d28fe B3.Lnhv.....p.(.
│ │ │ -  0x00847740 e83a1faf dc286eef 433d385f dca30068 .:...(n.C=8_...h
│ │ │ -  0x00847750 6be7fa0f d35f567e 685ae141 332c6c6d k...._V~hZ.A3,lm
│ │ │ -  0x00847760 58acafa2 97b56ba5 45cf3dae c7c6314d X.....k.E.=...1M
│ │ │ -  0x00847770 cb7b3514 24beed93 8337415e df876e17 .{5.$....7A^..n.
│ │ │ -  0x00847780 67bd0ab7 042bfb81 1f39b1e3 7bbdd072 g....+...9..{..r
│ │ │ -  0x00847790 f5d879b6 9a94f4f4 35d4c812 354c337c ..y.....5...5L3|
│ │ │ -  0x008477a0 2fb6bcb8 f7afd6bf faf546cf f8353ac9 /.........F..5:.
│ │ │ -  0x008477b0 d55791ef 26b1c5d6 05a6b236 5bbe73dd .W..&......6[.s.
│ │ │ -  0x008477c0 d655276a 41a7d1c3 ca9b7610 fa8115c6 .U'jA.....v.....
│ │ │ -  0x008477d0 598f45cc efb11ffc 5e682fc3 1e35c1bc Y.E.....^h/..5..
│ │ │ -  0x008477e0 d20db0a0 8eb6c898 e6f14960 c27eea30 ..........I`.~.0
│ │ │ -  0x008477f0 a112dceb f59a3f10 91206d9c 6c85a11f ......?.. m.l...
│ │ │ -  0x00847800 364c5d09 c23766ee f5d08305 68987bcb 6L]..7f.....h.{.
│ │ │ -  0x00847810 7d632e30 bb8689dc edeaf2c4 8fc025ae }c.0..........%.
│ │ │ -  0x00847820 622776ad 639a391e db7614eb 76166b05 b'v.c.9..v..v.k.
│ │ │ -  0x00847830 253a3eb4 5cd70922 27fa86e8 f2360bce %:>.\.."'....6..
│ │ │ -  0x00847840 f6241cd7 2f233fd4 4d27897a 1c8ba103 .$../#?.M'.z....
│ │ │ -  0x00847850 9bed3722 aad238b1 81c79559 5ca43e5f ..7"..8....Y\.>_
│ │ │ -  0x00847860 cde1206d 0997585d 9311578e e17bf53a .. m..X]..W..{.:
│ │ │ -  0x00847870 b35eafaf cfa2bbd4 0921d5ae a5cf31cc .^.......!....1.
│ │ │ -  0x00847880 cf2a11d0 d8b743b5 a2e998a1 9d0be3ab .*....C.........
│ │ │ -  0x00847890 ab585adb 3e6d7dbf bedbf83b ab5de6e6 .XZ.>m}....;.]..
│ │ │ -  0x008478a0 c7abc860 3bb9f2da 66015b59 9776a91c ...`;...f.[Y.v..
│ │ │ -  0x008478b0 02b68283 951fd442 55ffdf80 ffab15ee .......BU.......
│ │ │ -  0x008478c0 7b54d53e b45debd9 722f61f8 29913d2f {T.>.]..r/a.).=/
│ │ │ -  0x008478d0 deb48d8d e39aef39 ef438302 b6c5fa73 .......9.C.....s
│ │ │ -  0x008478e0 0aca746d 427dcbfd a4d06fe3 bee9fc59 ..tmB}....o....Y
│ │ │ -  0x008478f0 15679bc0 8344ee76 f53312bf 89b873a3 .g...D.v.3....s.
│ │ │    0x00847900 7f8ffc8f 75057e00 6914353e 3dafccfd ....u.~.i.5>=...
│ │ │    0x00847910 6ae036f7 bc5a2139 3b5cb176 b52d28fb j.6..Z!9;\.v.-(.
│ │ │    0x00847920 05f17e5e 010ff17e 3ad5f9a5 56f53c3f ..~^...~:...V.<?
│ │ │ +  0x00847930 7edf5b3b 611417fe fc707648 d4a9edf7 ~.[;a....pvH....
│ │ │ +  0x00847940 7fadeeb2 fc9c58c1 4fc6f18f ace68f25 ......X.O......%
│ │ │ +  0x00847950 cf99905f 83e11bbe 37bac20f fafead6c ..._....7......l
│ │ │ +  0x00847960 f9137ef9 c9fcfc75 5e10bac6 ab1327cb ..~....u^.....'.
│ │ │ +  0x00847970 88fdb01d 5a919f84 86d50e42 cbf57593 ....Z......B..u.
│ │ │ +  0x00847980 210d7d17 ae91ef96 27216b7d e7b859ef !.}.....'!k}..Y.
│ │ │ +  0x00847990 4b125ac4 0acd3bdf 8b7fffac 1bdb1f91 K.Z...;.........
│ │ │ +  0x008479a0 54529d2a ddbc28fb 9c24fc90 ae7293f3 TR.*..(..$...r..
│ │ │ +  0x008479b0 83caa238 73ad9e13 ebae6334 2fdce1da ...8s.....c4/...
│ │ │ +  0x008479c0 3efb78f0 d6cef18e e5a99992 ff09a91f >.x.............
│ │ │ +  0x008479d0 afca9b76 ecfbee4a 0f1b1859 da8e363a ...v...J...Y..6:
│ │ │ +  0x008479e0 6cef500b b5a0ccbd 43085d57 c940c9e6 l.P.....C.]W.@..
│ │ │ +  0x008479f0 2bdb4638 17393b1a 7c8b0495 d4bb72a0 +.F8.9;.|.....r.
│ │ │ +  0x00847a00 72dca872 bfc6a657 0fda6060 d0fcb40d r..r...W..``....
│ │ │ +  0x00847a10 c61c7660 e1c1ddad c8771d93 59cebd3e ..v`.....w..Y..>
│ │ │ +  0x00847a20 a52cc7b5 b9b7caff 5f8b78a7 3bde0131 .,......_.x.;..1
│ │ │ +  0x00847a30 5b8a73c0 673bf6bf 10e1ebc7 4e6ced5e [.s.g;......Nl.^
│ │ │ +  0x00847a40 2a1eabee 2bff0628 adab78d5 2ea8f129 *...+..(..x....)
│ │ │ +  0x00847a50 80bbfdfa f169ff78 488a5a87 be5eec13 .....i.xH.Z..^..
│ │ │ +  0x00847a60 ca4c0007 1f7ec0c5 9d0bbb88 bfc744e6 .L...~........D.
│ │ │ +  0x00847a70 f6fa6e4a 38eea61c 6f63854e 7cb66b39 ..nJ8...oc.N|.k9
│ │ │ +  0x00847a80 f34195c8 17e69996 e1877ad9 13bcbfd5 .A........z.....
│ │ │ +  0x00847a90 b4033539 df8dff9d 983ec2cd d6cadab0 ..59.....>......
│ │ │ +  0x00847aa0 473c47c6 57ebe531 bcfec61c 7885f870 G<G.W..1....x..p
│ │ │ +  0x00847ab0 1f5a1003 8511f500 a950dd7f 0cea2a31 .Z.......P....*1
│ │ │ +  0x00847ac0 397c3d55 b4a37f0e 44573f47 5876be7f 9|=U....DW?GXv..
│ │ │ +  0x00847ad0 4006b56a 41fb2da6 ffddd0ca 6bf5e4a2 @..jA.-.....k...
│ │ │ +  0x00847ae0 ca0c0e09 70fa06fb 359f6922 04e8d7c0 ....p...5.i"....
│ │ │ +  0x00847af0 3a3d0086 07bb76f6 d522f34b 74f882b1 :=....v..".Kt...
│ │ │ +  0x00847b00 76300abf daa6135a 4681d1df 7fcb9eea v0.....ZF.......
│ │ │ +  0x00847b10 f7437f09 e6570fca c3fbd3c1 70e59bc6 .C...W......p...
│ │ │ +  0x00847b20 e6ef196b 3b5c36e5 809f3f16 fdea97ae ...k;\6...?.....
│ │ │ +  0x00847b30 ffb796bc 7e7c5e58 e10b1853 8ff59eb3 ....~|^X...S....
│ │ │ +  0x00847b40 d36deb8f e8d9fe4f ba73fb2b 3db2aec5 .m.....O.s.+=...
│ │ │ +  0x00847b50 dfbf7c26 fc32fb24 ae166962 e4c8d13f ..|&.2.$..ib...?
│ │ │ +  0x00847b60 3f2043f2 9f15c114 ccac23e0 acf36cec ? C.......#...l.
│ │ │ +  0x00847b70 8c674c07 7b3cece6 e6ce70e4 cf66b0fc .gL.{<....p..f..
│ │ │ +  0x00847b80 fce07f99 c9295107 8e3cdeb8 fac2f44d .....)Q..<.....M
│ │ │ +  0x00847b90 0939589d ef652ade 1ae33ba4 0f3fedf4 .9X..e*...;..?..
│ │ │ +  0x00847ba0 451a7d99 dd272bbe e3cacea7 dcfc7cff E.}..'+.......|.
│ │ │ +  0x00847bb0 acf3f3ae ec1077b2 1839f267 828c5d37 ......w..9.g..]7
│ │ │ +  0x00847bc0 5cceb8ad f6447ced e93ed39e b65d99ca \....D|..>...]..
│ │ │ +  0x00847bd0 7b59c27b 591aed65 69baafcc 8d97e3bb {Y.{Y..ei.......
│ │ │ +  0x00847be0 5c1f7777 4b8fb8a0 5351477b 3c946d43 \.wwK...SQG{<.mC
│ │ │ +  0x00847bf0 78c8567c ec2a8b34 58ed1ea9 f634e8ca x.V|.*.4X....4..
│ │ │ +  0x00847c00 defdb3b9 e86cabf3 57633759 2e82677d .....l..Wc7Y..g}
│ │ │ +  0x00847c10 2136be37 79776b8e edae4c47 0976647b !6.7ywk...LG.vd{
│ │ │ +  0x00847c20 29214755 e58e42a7 1d599aef 152a0b9a )!GU..B..Y...*..
│ │ │ +  0x00847c30 3ab2f16c b097a581 8d8728c1 2a4eb034 :..l......(.*N.4
│ │ │ +  0x00847c40 ca646994 6055e68a eb342dde 0ff6ca4c .di.`U...4-....L
│ │ │ +  0x00847c50 cc099d26 581d09ab 21ca7036 48b123ee ...&X...!.p6H.#.
│ │ │ +  0x00847c60 71feb8c1 33713f51 0d1bcfc4 14ab321b q...3q?Q......2.
│ │ │ +  0x00847c70 2f4b8358 a1737132 1ba40a1d ecc99396 /K.X.sq2........
│ │ │ +  0x00847c80 2974cb4d c6a304e7 23a4509c 4e8efa07 )t.M....#.P.N...
│ │ │ +  0x00847c90 7b7928ee d95c264b 2e6449f6 4196add0 {y(..\&K.dI.A...
│ │ │ +  0x00847ca0 b94032b1 43f87d86 87a2c8f4 a9a384e4 .@2.C.}.........
│ │ │ +  0x00847cb0 03519b89 08ab7242 a49158ca 4be5a198 .Q....rB..X.K...
│ │ │ +  0x00847cc0 c1339c1b d923dda6 9acaec2a e43a47bd .3...#.....*.:G.
│ │ │ +  0x00847cd0 a9424729 9e15575d 62d8d229 1b3b287d .BG)..W]b..).;(}
│ │ │ +  0x00847ce0 70b4c7c6 f9202174 90cad236 7da486a8 p.... !t...6}...
│ │ │ +  0x00847cf0 d0118f79 0cbec988 6a2758d5 448561d1 ...y....j'X.D.a.
│ │ │ +  0x00847d00 1222c9a8 b85ffa05 b601af65 306e0ef2 ."..._.....e0n..
│ │ │ +  0x00847d10 002b07f3 153a4d49 318e8771 13098bdf .+...:MI1..q....
│ │ │ +  0x00847d20 8f75508e 1d882556 74f4277c 966c4e61 .uP...%Vt.'|.lNa
│ │ │ +  0x00847d30 efef1684 6e68b1ce 06a7d041 3e817b3a ....nh.....A>.{:
│ │ │ +  0x00847d40 15143a10 09bbdf32 3f12759b 1049e3aa ..:....2?.u..I..
│ │ │ +  0x00847d50 7e24921d 2b749461 789f8f12 2219353f ~$..+t.ax...".5?
│ │ │ +  0x00847d60 4fa42276 b44cdc13 554bb024 730c2b7c O."v.L..UK.$s.+|
│ │ │ +  0x00847d70 ce0dd029 2a54de93 99b8c712 bc1fe52c ...)*T.........,
│ │ │ +  0x00847d80 269ce3e7 4ca18374 b2b8141b f7d16426 &...L..t......d&
│ │ │ +  0x00847d90 72249fda 18e29a3e 52858e3a cc778089 r$.....>R..:.w..
│ │ │ +  0x00847da0 824c8d27 198b37f0 294f7623 f0d59e14 .L.'..7.)Ov#....
│ │ │ +  0x00847db0 3ecb2af2 3a13558e 15aa75c8 78cf833f >.*.:.U...u.x..?
│ │ │ +  0x00847dc0 f00cc19c 0c4b0f54 a1830e99 31ff2498 .....K.T....1.$.
│ │ │ +  0x00847dd0 0e72b6be 14c31a96 f72457a8 dc61f6c0 .r.......$W..a..
│ │ │ +  0x00847de0 987c9b60 ba8c983d 54b6b13a 8779a296 .|.`...=T..:.y..
│ │ │ +  0x00847df0 8929c9c0 a7a384a8 76aa5063 3f01dd33 .)......v.Pc?..3
│ │ │ +  0x00847e00 51c0aab9 29f2452b d639afc4 19c8cdb7 Q...).E+.9......
│ │ │ +  0x00847e10 804f5849 db84a85a 5cd8ac21 e6e31cc7 .OXI...Z\..!....
│ │ │ +  0x00847e20 45ec8c00 37e802fb 3ac5bd5c e4436e24 E...7...:..\.Cn$
│ │ │ +  0x00847e30 449ae6b5 75cc50e9 fb293781 b5a4f343 D...u.P..)7....C
│ │ │ +  0x00847e40 acd80a95 d10470d0 7bb01f11 d0236d21 ......p.{....#m!
│ │ │ +  0x00847e50 8698ef20 d7d93ad3 ad685219 7259fc8e ... ..:..hR.rY..
│ │ │ +  0x00847e60 5c4eb134 6f8c6316 9f0b908d 53ccd669 \N.4o.c.....S..i
│ │ │ +  0x00847e70 d021c777 d518de16 313c1373 ac82af47 .!.w....1<.s...G
│ │ │ +  0x00847e80 9dd37ba8 318314bb 1a4f40c7 a2598ea2 ..{.1....O@..Y..
│ │ │ +  0x00847e90 56e42cec 980c450e abf79b37 6a4dccfc V.,...E....7jM..
│ │ │ +  0x00847ea0 2fcd1342 710ef8c8 10746f6b 3a65e913 /..Bq....tok:e..
│ │ │ +  0x00847eb0 5520afe9 3c93a539 e42da7b0 75df2259 U ..<..9.-..u."Y
│ │ │ +  0x00847ec0 021c9a88 1d242874 8b20fe48 063ae7b0 .....$(t. .H.:..
│ │ │ +  0x00847ed0 6e7bec88 19a6702f ef09ab09 46acd029 n{....p/....F..)
│ │ │ +  0x00847ee0 7b4e585c 8e3a2c27 a501d490 6c2269a0 {NX\.:,'....l"i.
│ │ │ +  0x00847ef0 134d607d 73436031 982f23d0 3751e731 .M`}sC`1./#.7Q.1
│ │ │ +  0x00847f00 f8652269 02ab0565 7d20477f a3221f1c .e"i...e} G.."..
│ │ │ +  0x00847f10 94907c24 147562c4 17579cd5 7d240b0a ..|$.ub..W..}$..
│ │ │ +  0x00847f20 355282f6 101fe964 3810b103 b1f94015 5R.....d8.....@.
│ │ │ +  0x00847f30 e62bc807 9c29f00e f2961a29 eb0b90e3 .+...).....)....
│ │ │ +  0x00847f40 d4e0d973 d500dc1c c30d788b 3a9817f9 ...s......x.:...
│ │ │ +  0x00847f50 267378bb e7f05044 241bf064 28f24422 &sx...PD$..d(.D"
│ │ │ -  0x00847930 7edf5b3b 611417fe fc707648 24d6f6fb ~.[;a....pvH$...
│ │ │ -  0x00847940 bf567759 7e4eace0 27e3f847 56f3c792 .VwY~N..'..GV...
│ │ │ -  0x00847950 e74cc8af c1f00ddf 1b5dfe07 7dff56b6 .L.......]..}.V.
│ │ │ -  0x00847960 fc09bffc 647efe3a 2ff05de3 d5899365 ....d~.:/.]....e
│ │ │ -  0x00847970 c47ed80e adc84f42 c36a07a1 e5fabac9 .~....OB.j......
│ │ │ -  0x00847980 9086be0b d7c877cb 9390b5be 73dcacf7 ......w.....s...
│ │ │ -  0x00847990 25092d62 85e69def c5bf7fd6 8ded8f48 %.-b...........H
│ │ │ -  0x008479a0 2aa94e95 6e5e947d 4e127e48 57b9c9f9 *.N.n^.}N.~HW...
│ │ │ -  0x008479b0 4165519c b956cf89 75d7319a 17ee706d AeQ..V..u.1...pm
│ │ │ -  0x008479c0 9f7d3c78 6be778c7 f2d44cc9 ff84d48f .}<xk.x...L.....
│ │ │ -  0x008479d0 57e54d3b f67d77a5 870d8c2c 6d471b1d W.M;.}w....,mG..
│ │ │ -  0x008479e0 b677a885 5a50e6de 2184aeab 64a064f3 .w..ZP..!...d.d.
│ │ │ -  0x008479f0 956d239c 8b9c1d0d be45824a ea5d3950 .m#......E.J.]9P
│ │ │ -  0x00847a00 396e543b bfc6a657 0fda6060 d0fcb40d 9nT;...W..``....
│ │ │ -  0x00847a10 c61c7660 e1c1ddad c8771d93 59de797d ..v`.....w..Y.y}
│ │ │ -  0x00847a20 4a598e6b 77de2aff 7f2de29d ee7807c4 JY.kw.*..-...x..
│ │ │ -  0x00847a30 6c29ce01 9fedd8ff 4284af1f 3bb1b57b l)......B...;..{
│ │ │ -  0x00847a40 a978acba affc1ba0 b4aee255 bba0c6a7 .x.........U....
│ │ │ -  0x00847a50 00eef6eb c7a7fde3 21296a1d fa7ab14f ........!)j..z.O
│ │ │ -  0x00847a60 2833011c 7cf80117 8b177611 7f8f89cc (3..|.....v.....
│ │ │ -  0x00847a70 edf5dd14 7fdc4d39 dec60a9d f86cd772 ......M9.....l.r
│ │ │ -  0x00847a80 e6832a91 2fcc332d c30ff5b2 27787fab ..*./.3-....'x..
│ │ │ -  0x00847a90 69076a72 be1bff3b 317d849b ad95b561 i.jr...;1}.....a
│ │ │ -  0x00847aa0 8f788e8c abd6cb63 78fd8d39 f00af1e1 .x.....cx..9....
│ │ │ -  0x00847ab0 3eb42006 0a23ea01 52a1baff 18d45562 >. ..#..R.....Ub
│ │ │ -  0x00847ac0 72f87aaa 6847ff1c 88ae7e8e b0ec7cff r.z.hG....~...|.
│ │ │ -  0x00847ad0 800c6ad5 82f65b4c ffbba195 d7eac945 ..j...[L.......E
│ │ │ -  0x00847ae0 95191c12 e0f40df6 6b3ed344 08d0af81 ........k>.D....
│ │ │ -  0x00847af0 757a000c 0f76edec ab45e697 e8f00563 uz...v...E.....c
│ │ │ -  0x00847b00 ed60147e b54d27b4 8c02a3bf ff963dd5 .`.~.M'.......=.
│ │ │ -  0x00847b10 ef87fe12 ccaf1e94 87f7a783 e1ca378d ..............7.
│ │ │ -  0x00847b20 cddf33d6 76b86cca 013f772c fad52f5d ..3.v.l..?w,../]
│ │ │ -  0x00847b30 ff6f2d79 fdf8bcb0 c21730a6 1eeb3d67 .o-y......0...=g
│ │ │ -  0x00847b40 a7dbd61f d1b3fd9f 74e7f657 7a645d0b ........t..Wzd].
│ │ │ -  0x00847b50 bf7ff94c b865f649 582dd2c4 c891a37f ...L.e.IX-......
│ │ │ -  0x00847b60 7e4086e4 3f2bbcc9 9b99c8e3 4c7c3676 ~@..?+......L|6v
│ │ │ -  0x00847b70 c633a683 3d1e7673 736738f2 6733587e .3..=.vssg8.g3X~
│ │ │ -  0x00847b80 7ef0bfcc e494a803 471e6f5c 7d61faa6 ~.......G.o\}a..
│ │ │ -  0x00847b90 841cacce f732156e 8df11dd2 879f76fa .....2.n......v.
│ │ │ -  0x00847ba0 228dbecc ee931527 bab2f329 373fdf3f "......'...)7?.?
│ │ │ -  0x00847bb0 ebdcbc2b 3bc49d2c 468efc99 2063d70d ...+;..,F... c..
│ │ │ -  0x00847bc0 97b3ce56 7b22bef6 749f694f dbae4ce5 ...V{"..t.iO..L.
│ │ │ -  0x00847bd0 bd2ce1bd 2c8df6b2 34dd57e6 c6cbf15d .,..,...4.W....]
│ │ │ -  0x00847be0 ae8fbbbb a5475cd0 a9a8a33d 1ecab6c1 .....G\....=....
│ │ │ -  0x00847bf0 3f642b2e 7695451a ac768f54 7b1a7465 ?d+.v.E..v.T{.te
│ │ │ -  0x00847c00 effed95c 88dbeafc d5d84d96 8be0595f ...\......M...Y_
│ │ │ -  0x00847c10 088def4d cedd9a63 bb2bd351 821dd95e ...M...c.+.Q...^
│ │ │ -  0x00847c20 4ac85155 5954e854 94a5f95e a132afa9 J.QUYT.T...^.2..
│ │ │ -  0x00847c30 231bcf06 7b591ad8 788812ac e2044ba3 #...{Y..x.....K.
│ │ │ -  0x00847c40 4c964609 56e54e71 9da6c5fb c15e9909 L.F.V.Nq.....^..
│ │ │ -  0x00847c50 39a1d304 ab237e35 4419ce06 2976843d 9....#~5D...)v.=
│ │ │ -  0x00847c60 ce1f3778 26ec27aa 61e39990 625566e3 ..7x&.'.a...bUf.
│ │ │ -  0x00847c70 6569102b 742e4c66 8354a183 3d79d232 ei.+t.Lf.T..=y.2
│ │ │ -  0x00847c80 856e3b93 f128c1f9 082914a7 93a3fec1 .n;..(...)......
│ │ │ -  0x00847c90 5e1e0a7b 3697c992 0b59927d 90652b74 ^..{6....Y.}.e+t
│ │ │ -  0x00847ca0 ce934c10 09b7cff0 5010983e 7594907c ..L.....P..>u..|
│ │ │ -  0x00847cb0 20683301 61554e88 34124a79 a93c1432  h3.aUN.4.Jy.<.2
│ │ │ -  0x00847cc0 78867323 7ba4db54 53995d85 5ce7a837 x.s#{..TS.].\..7
│ │ │ -  0x00847cd0 55e828c5 b3e2aa4b 0c5b3a65 6307a50f U.(....K.[:ec...
│ │ │ -  0x00847ce0 8ef6d838 1f24840e 5259daa6 8fd41014 ...8.$..RY......
│ │ │ -  0x00847cf0 3ae23087 c1371951 ed04ab9a a0302c5a :.0..7.Q.....0,Z
│ │ │ -  0x00847d00 42241915 f74bbfc0 36e0b40c c6cd411e B$...K..6.....A.
│ │ │ -  0x00847d10 60edc07c 854e5352 8ce360dc 44c2c2f7 `..|.NSR..`.D...
│ │ │ -  0x00847d20 631d9463 07428915 1dfd099f 25bba3b0 c..c.B......%...
│ │ │ -  0x00847d30 f7770b42 37b45867 a3a3d041 3e817b3a .w.B7.Xg...A>.{:
│ │ │ -  0x00847d40 e5153a10 08bbdf32 3f12759b 1049eb54 ..:....2?.u..I.T
│ │ │ -  0x00847d50 fd48243b 56e828c3 f03e1f25 44326a7e .H$;V.(..>.%D2j~
│ │ │ -  0x00847d60 9e4845ec 6899b027 aa966049 ee30acf0 .HE.h..'..`I.0..
│ │ │ -  0x00847d70 393740a7 a050794f 66c21e4b f07e94b3 97@..PyOf..K.~..
│ │ │ -  0x00847d80 98708e9f 33850ed2 c9e2526c dc479399 .p..3.....Rl.G..
│ │ │ -  0x00847d90 d021f9d4 c610d7f4 912a7424 32df0126 .!.......*t$2..&
│ │ │ -  0x00847da0 0a32358e 642cdec0 a71cd98d c0577b52 .25.d,.......W{R
│ │ │ -  0x00847db0 f82cabc8 1327aa1c 2b5413c9 78cf813f .,...'..+T..x..?
│ │ │ -  0x00847dc0 f00cc19c 0c4b0f54 a10391cc 987f124c .....K.T.......L
│ │ │ -  0x00847dd0 07395b5f 8a610dcb 7b922b54 16993d30 .9[_.a..{.+T..=0
│ │ │ -  0x00847de0 26df2698 2e23660f 956dacce 619ea065 &.&..#f..m..a..e
│ │ │ -  0x00847df0 424a32f0 e92821aa 9d2ad4d8 4f40f74c BJ2..(!..*..O@.L
│ │ │ -  0x00847e00 e0b16a6e 8a7cd18a 75ce2b71 0672f32d ..jn.|..u.+q.r.-
│ │ │ -  0x00847e10 e0e357d2 3621aa16 17366b88 f938c771 ..W.6!...6k..8.q
│ │ │ -  0x00847e20 113b23c0 0dbac03e b1b8978b 7cc88d84 .;#....>....|...
│ │ │ -  0x00847e30 48d3bcb6 8e192a7d 3fed4c60 2de9fc10 H.....*}?.L`-...
│ │ │ -  0x00847e40 2bb64265 34011cf4 1eec4704 f4485b88 +.Be4.....G..H[.
│ │ │ -  0x00847e50 21e63bc8 75b6ce74 2b985486 5c16be23 !.;.u..t+.T.\..#
│ │ │ -  0x00847e60 97532ccd 1be398c5 e70264e3 14b3751a .S,.......d...u.
│ │ │ -  0x00847e70 88e4f8ae 1ac3db22 8667428e 55f0f548 .......".gB.U..H
│ │ │ -  0x00847e80 3cbd871a 3348b1ab 7104742c 9ae5286a <...3H..q.t,..(j
│ │ │ -  0x00847e90 45cec28e c950e860 f57ef346 ad8999ff E....P.`.~.F....
│ │ │ -  0x00847ea0 a5794228 ce011f19 82ee6d4d a72c7da2 .yB(......mM.,}.
│ │ │ -  0x00847eb0 0ae4359d 67b23487 bced286c ddb74896 ..5.g.4...(l..H.
│ │ │ -  0x00847ec0 00872660 07f10add 22883f92 81ce39ac ..&`....".?...9.
│ │ │ -  0x00847ed0 db1e3b42 8629dccb 7bc26a82 112b74ca ..;B.)..{.j..+t.
│ │ │ -  0x00847ee0 9e131697 2391e5a4 34801a92 4d240d74 ....#...4...M$.t
│ │ │ -  0x00847ef0 a209ac6f 6ef02c06 f36504fa 26ea3c06 ...on.,..e..&.<.
│ │ │ -  0x00847f00 bf4c248d 67b5a0ac 0fe4e86f 54e48383 .L$.g......oT...
│ │ │ -  0x00847f10 12928ff8 a24e8cb8 e28ab3ba 8f645ea1 .....N.......d^.
│ │ │ -  0x00847f20 464ad01e e2239d0c 07027620 361fa8c2 FJ...#....v 6...
│ │ │ -  0x00847f30 7c05f980 3305de41 de522365 7d01729c |...3..A.R#e}.r.
│ │ │ -  0x00847f40 1a1c7bae 1a80bbc3 7003dea2 0ee645be ..{.....p.....E.
│ │ │ -  0x00847f50 c91dbcdd 77f05040 241b7064 28704422 ....w.P@$.pd(pD"
│ │ │    0x00847f60 9ba3ffe1 4aa767eb 30853cc8 c9b85cb7 ....J.g.0.<...\.
│ │ │ +  0x00847f70 4591d338 2bec9ccc aa769671 f5a4890a E..8+....v.q....
│ │ │ +  0x00847f80 d532bcc3 7b7978f0 ef886731 2fe1f850 .2..{yx...g1/..P
│ │ │ +  0x00847f90 73894464 a81d50af b48ce5bb 58acef34 s.Dd..P.....X..4
│ │ │ +  0x00847fa0 63fe576d 9ed5700a 18a6887c d6e2c950 c.Wm..p....|...P
│ │ │ +  0x00847fb0 e48ff15a 62c0755f 8bc481eb 9dcf7c9a ...Zb.u_......|.
│ │ │ +  0x00847fc0 8fcade33 c84bdf77 6a3e578f 983b0a1d ...3.K.wj>W..;..
│ │ │ +  0x00847fd0 21a88124 9fc3cf21 07c06f82 42e719d9 !..$...!..o.B...
│ │ │ +  0x00847fe0 b1bc1759 de33bc03 a8b3452d cf31d450 ...Y.3....E-.1.P
│ │ │ +  0x00847ff0 0137d6d0 22ef8b3e da18cfa8 a80d327a .7.."..>......2z
│ │ │ +  0x00848000 e37d0ef1 53d478c4 29d410b0 83f232ae .}..S.x.).....2.
│ │ │ +  0x00848010 523c1339 f01171c4 1c4b728c 2106f201 R<.9..q..Kr.!...
│ │ │ +  0x00848020 52d46d82 739b2fea d114ea51 d5a61483 R.m.s./....Q....
│ │ │ -  0x00847f70 4591d338 2bec9ccc aa769671 f5a4090a E..8+....v.q....
│ │ │ -  0x00847f80 d532bcc3 7b7978f0 ef886331 2fe1f850 .2..{yx...c1/..P
│ │ │ -  0x00847f90 73894464 a81d50af b48ce5bb 50acef34 s.Dd..P.....P..4
│ │ │ -  0x00847fa0 63fe576d 8ed5700a 18a6887c d6e2c950 c.Wm..p....|...P
│ │ │ -  0x00847fb0 e08ef15a 62c0755f 0bc481eb 9dcf7c9a ...Zb.u_......|.
│ │ │ -  0x00847fc0 8fcade33 c84bdf8b 359fab47 cca24247 ...3.K..5..G..BG
│ │ │ -  0x00847fd0 086a20c9 e7f073c8 01f01baf d0794676 .j ...s......yFv
│ │ │ -  0x00847fe0 2cef0596 f70cef00 ea6c51cb 730c3594 ,........lQ.s.5.
│ │ │ -  0x00847ff0 c78d35b4 c8fba28f 36c6332a 6a838cde ..5.....6.3*j...
│ │ │ -  0x00848000 789f43fc 14351e75 146af0d8 41791957 x.C..5.u.j..Ay.W
│ │ │ -  0x00848010 299e091d f0117184 1c4b728c 2106f201 ).....q..Kr.!...
│ │ │ -  0x00848020 52d46d82 739b2bea d114ea51 d5a61483 R.m.s.+....Q....
│ │ │    0x00848030 4caab13e 4b246cb3 fe72c03c 1b147d81 L..>K$l..r.<..}.
│ │ │ +  0x00848040 add308e2 bca3d0ad 809dca7b 2a433dce ...........{*C=.
│ │ │ +  0x00848050 59cc407c 16b1bf27 d531aa06 f1076b04 Y.@|...'.1....k.
│ │ │ +  0x00848060 7eaef009 392b6cda 725aae25 1369202a ~...9+l.rZ.%.i *
│ │ │ +  0x00848070 2a4e0895 2137f253 feb25c02 cec1412c *N..!7.S..\...A,
│ │ │ +  0x00848080 621538c0 16bdb5a6 f250e426 2aacd3b6 b.8......P.&*...
│ │ │ +  0x00848090 f348e750 df3a5a33 9f888bfa 3f2aaef4 .H.P.:Z3....?*..
│ │ │ +  0x008480a0 f17aa56a b942ed4e a1df4064 5cc4faa4 .z.j.B.N..@d\...
│ │ │ +  0x008480b0 a8671919 d6e2ac43 9cf2b9a7 6564268a .g.....C....ed&.
│ │ │ +  0x008480c0 e4724f39 e5187012 c84f7553 e65e399e .rO9..p..OuS.^9.
│ │ │ +  0x008480d0 d6c797f1 c9bfe63a 73e8e959 c16fa0cf .......:s..Y.o..
│ │ │ +  0x008480e0 c8459ea8 a60ffe99 4872fea6 7f8a9ade .E......Hr......
│ │ │ +  0x008480f0 2964cbbc c97205a3 cb3955f8 68266d79 )d...r...9U.h&my
│ │ │ +  0x00848100 889b220f 64a821fb 223f3596 17900707 ..".d.!."?5.....
│ │ │ +  0x00848110 2c447a38 711e3a87 3c819885 f727bc5b ,Dz8q.:.<....'.[
│ │ │ +  0x00848120 3b855e4d 76d0d7e6 a8888b29 c47f5af4 ;.^Mv......)..Z.
│ │ │ +  0x00848130 7bc8a369 56f6bb0e e17151db a806dc05 {..iV....qQ.....
│ │ │ +  0x00848140 4d0efe2c aefbc9a1 d7a9cb4d 431ed965 M..,.......MC..e
│ │ │ +  0x00848150 df287def 966b352d e664f5fe 78f2bd26 .(}..k5-.d..x..&
│ │ │ +  0x00848160 6af980d5 4ea8c984 8e587d62 38993df7 j...N....X}b8.=.
│ │ │ +  0x00848170 3e019e31 861c623f 959e8e39 c26af27d >..1..b?...9.j.}
│ │ │ +  0x00848180 443291c7 c03d8113 d3694763 35190377 D2...=...iGc5..w
│ │ │ +  0x00848190 a97239d6 8fb0fac8 b338cf97 25c65119 .r9......8..%.Q.
│ │ │ +  0x008481a0 1f468da3 4c24a31a 4f3996cc 6f8cb7cb .F..L$..O9..o...
│ │ │ +  0x008481b0 987f5c4c 24c85fcc 6a8342a7 15cc03d6 ..\L$._.j.B.....
│ │ │ +  0x008481c0 dfb0fa18 4d86a248 a8c1fa1b a65be0cf ....M..H.....[..
│ │ │ +  0x008481d0 88a8508b 8d92cb18 9952ee01 9499d8c1 ..P......R......
│ │ │ +  0x008481e0 2c968c14 7a3cab49 d21dc373 ea79c7bd ,...z<.I...s.y..
│ │ │ +  0x008481f0 4c874838 21ea885f 0d11afd0 2de38d98 L.H8!.._....-...
│ │ │ +  0x00848200 f1bf47e8 75298bf7 924fb198 83fb7c8e ..G.u)...O....|.
│ │ │ +  0x00848210 d8fd132e 7a193c93 e61ceb81 457f4bc9 ....z.<.....E.K.
│ │ │ +  0x00848220 7c9f620a 9c4db661 bf445452 f28c729d |.b..M.a.DTR..r.
│ │ │ +  0x00848230 2b3579a2 cad03f39 ac2ea9a2 42fc1b39 +5y...?9....B..9
│ │ │ +  0x00848240 c4bda2ca c0d10456 e3a581a0 a898635c .......V......c\
│ │ │ +  0x00848250 c119ecad 2dd4dd29 c811f050 14b0046b ....-..)...P...k
│ │ │ +  0x00848260 34a8eed3 522c19a7 bd9cb445 a5fde7fc 4...R,.....E....
│ │ │ +  0x00848270 86e13119 af3cd4b3 920be55a 75df051c ..1..<.....Zu...
│ │ │ +  0x00848280 a0339148 04fb9a89 0af1027b 049bf10a .3.H.......{....
│ │ │ +  0x00848290 b60754ef df8af71c 7824a6f3 269e9860 ..T.....x$..&..`
│ │ │ +  0x008482a0 89ed3f72 22000639 2df71819 a610974b ..?r"..9-......K
│ │ │ +  0x008482b0 1ec33a15 3d3c2d6a b58118ef 66bd0ff6 ..:.=<-j....f...
│ │ │ +  0x008482c0 0c58206f f63b2365 9c69becf 146af393 .X o.;#e.i...j..
│ │ │ +  0x008482d0 19d4cb53 8c36c404 47e83699 a85a87f9 ...S.6..G.6..Z..
│ │ │ +  0x008482e0 249f23ad 9973b23c c6452d10 146a23c0 $.#..s.<.E-..j#.
│ │ │ +  0x008482f0 89f32df8 2e2794e5 044f1837 9be62b09 ..-..'...O.7..+.
│ │ │ +  0x00848300 fab5d699 cc508a81 fb8f8b3a 3739f0b4 .....P.....:79..
│ │ │ +  0x00848310 e1c91f44 9de62c36 f37bbee0 9203e1ad ...D..,6.{......
│ │ │ +  0x00848320 dea1d039 0f7e98a8 4636cdd9 3ed2061e ...9.~..F6..>...
│ │ │ +  0x00848330 3651e54c 9630e846 b264ec15 6a73e79f 6Q.L.0.F.d..js..
│ │ │ +  0x00848340 9bec027e c76a11ab 3f03b1e0 5783cee4 ...~.j..?...W...
│ │ │ +  0x00848350 d473205f 20cf5222 916b3823 d1169d60 .s _ .R".k8#...`
│ │ │ +  0x00848360 b5b843cb d9a78df9 f921d317 f79c397e ..C......!....9~
│ │ │ +  0x00848370 9c680bce fd32bb6f 3eef18ca b6b67bf4 .h...2.o>.....{.
│ │ │ +  0x00848380 d8d905fd 94cbcea7 adf92477 654ae07e ..........$weJ.~
│ │ │ +  0x00848390 67ecbaf1 97197088 019c9964 cba74fae g.....p....d..O.
│ │ │ +  0x008483a0 f6f420ad 84c704ce 4af44567 bb5c2c83 .. .....J.Eg.\,.
│ │ │ +  0x008483b0 d5ce45cb 996c1bbb c7dc1cdf 65f04e5b ..E..l......e.N[
│ │ │ +  0x008483c0 a482f6e4 821cb4ca 9153c8b8 fdcf97f1 .........S......
│ │ │ +  0x008483d0 5da22fb8 8d399edb fa62da95 77b2238f ]./..9...b..w.#.
│ │ │ +  0x008483e0 ef90f9f9 3ed0bc47 b49c7736 abc5bc2b ....>..G..w6...+
│ │ │ +  0x008483f0 7b8d6739 8e3cbe77 97bc9b7c 99c97b23 {.g9.<.w...|..{#
│ │ │ +  0x00848400 8f37caee 3159821d fc5da421 ee793986 .7..1Y...].!.y9.
│ │ │ +  0x00848410 b99f361a ffb83dd9 f358b527 c3c3410e ..6...=..X.'..A.
│ │ │ +  0x00848420 bec5c301 82b31e73 7cdb95e9 b43c1f9a .......s|....<..
│ │ │ +  0x00848430 838f1d25 aff93480 731b6d26 dbdad303 ...%..4.s.m&....
│ │ │ +  0x00848440 3276ae63 3e3db8ea ee2e5eaa c8399d15 2v.c>=....^..9..
│ │ │ +  0x00848450 3d6c0c7e b331bcfb 8d35abf8 762727cb =l.~.1...5..v''.
│ │ │ +  0x00848460 e25c886a 8b94aa8b ee96cd1b dfd1e562 .\.j...........b
│ │ │ +  0x00848470 eac8e307 cea0c821 4fd891c7 cb6cc5a3 .......!O....l..
│ │ │ +  0x00848480 5778e4cf 0fcf0dd8 9fbfd0fd 333b1f93 Wx..........3;..
│ │ │ +  0x00848490 c45b4520 fc3217ff fba1d541 ff6e797e .[E .2.....A.ny~
│ │ │ +  0x008484a0 3bb4024b 8f2b07a7 41fae631 e9e14fdf ;..K.+..A..1..O.
│ │ │ +  0x008484b0 2adf7abf 71f8fbf2 eaa0b63c fdac1fd9 *.z.q......<....
│ │ │ +  0x008484c0 1abe9bec bcb33351 9a44b1b3 ce0e227b ......3Q.D...."{
│ │ │ +  0x008484d0 ec8fc35f ff416d93 daf2d276 bc12e9e1 ..._.Am....v....
│ │ │ +  0x008484e0 2fe25adf 77485d39 a73d9e1e 578dbd74 /.Z.wH]9.=..W..t
│ │ │ +  0x008484f0 34fec3e7 b030eca5 f1c0faad 3f67ba7c 4....0......?g.|
│ │ │ +  0x00848500 20fff5ff fdf1dbbb 56f18712 580f02c7  .......V...X...
│ │ │ +  0x00848510 b3e70fca 7ff52068 9b9cd115 d7b7461b ...... h......F.
│ │ │ +  0x00848520 f1fa2d12 84db2b23 8aae767a f0db1fff ..-...+#..vz....
│ │ │ +  0x00848530 3b00b1d1 59a3f038 00003c73 76672078 ;...Y..8..<svg x
│ │ │ -  0x00848040 add308e2 5c54e896 c74ee53d 95a11ee7 ....\T...N.=....
│ │ │ -  0x00848050 2c66203e 8bd8df93 ea185583 f8833502 ,f >......U...5.
│ │ │ -  0x00848060 3f57f884 9c15366d 3b5aae25 13692028 ?W....6m;Z.%.i (
│ │ │ -  0x00848070 2a4e0895 2137f253 feb25c02 ced18158 *N..!7.S..\....X
│ │ │ -  0x00848080 c42a7080 2d7a6b4d e5a1d099 a8b04e5b .*p.-zkM......N[
│ │ │ -  0x00848090 f191cea1 be895a33 9f888bfa 3f2aaef4 ......Z3....?*..
│ │ │ -  0x008480a0 f17aa56a b9426db1 d06f2032 2e627d52 .z.j.Bm..o 2.b}R
│ │ │ -  0x008480b0 d4b38c0c 6b712612 a77cee69 19990902 ....kq&..|.i....
│ │ │ -  0x008480c0 b9dc534e 39069c04 f253dd94 b9578ea7 ..SN9....S...W..
│ │ │ -  0x008480d0 f5f1657c 72afb9ce 1c7a7a56 f01be833 ..e|r....zzV...3
│ │ │ -  0x008480e0 729127aa e9837f26 929cbfe9 9fa2a68b r.'....&........
│ │ │ -  0x008480f0 856c9933 59ae6074 39a70a1f cda42d07 .l.3Y.`t9.....-.
│ │ │ -  0x00848100 7153e481 0c35645f e4a7c6f2 02f2e080 qS...5d_........
│ │ │ -  0x00848110 85480f27 ce43e790 2710b3f0 fe84776b .H.'.C..'.....wk
│ │ │ -  0x00848120 a7d0abc9 0efada1c 15713185 f84f8b7e .........q1..O.~
│ │ │ -  0x00848130 0f7934cd ca7e2712 0e17b58d 6ac05dd0 .y4..~'.....j.].
│ │ │ -  0x00848140 e4e0cfe2 ba9f1c7a 9dbadc34 e4915df6 .......z...4..].
│ │ │ -  0x00848150 8dd2f76e b956d362 4e56ef8f 27df6b82 ...n.V.bNV..'.k.
│ │ │ -  0x00848160 960f58ed 849a4ce8 88d52786 93d973ef ..X...L...'...s.
│ │ │ -  0x00848170 13e01963 c821f653 e9e9b843 584dbe8f ...c.!.S...CXM..
│ │ │ -  0x00848180 48267018 b8277062 3a153556 93317097 H&p..'pb:.5V.1p.
│ │ │ -  0x00848190 2a9763fd 08ab8f1c 8bf37c59 621c95f1 *.c.......|Yb...
│ │ │ -  0x008481a0 61d438ca 4432aaf1 9463c9fc c678bb8c a.8.D2...c...x..
│ │ │ -  0x008481b0 f9c7c544 82fcc5ac 3628745a c13c60fd ...D....6(tZ.<`.
│ │ │ -  0x008481c0 0dab8fd1 64280884 1aacbf61 ba05fe8c ....d(.....a....
│ │ │ -  0x008481d0 880ab5d8 28b98c91 29e51e40 99092266 ....(...)..@.."f
│ │ │ -  0x008481e0 b164a4d0 e3594d92 ee189e53 cf3bee65 .d...YM....S.;.e
│ │ │ -  0x008481f0 4422e184 a8236e35 449c42b7 8c3762c6 D"...#n5D.B..7b.
│ │ │ -  0x00848200 ff1ea1d7 a52cde4b 3ec5620e eef33962 .....,.K>.b...9b
│ │ │ -  0x00848210 f74fb8e8 65f04c9a 77580f2c fa5b4ae6 .O..e.L.wX.,.[J.
│ │ │ -  0x00848220 fb1453e0 6cb20dfb 25a29292 6794eb5c ..S.l...%...g..\
│ │ │ -  0x00848230 a9c91355 86fed9c1 ea922a2a c4bf9143 ...U......**...C
│ │ │ -  0x00848240 dc2baa0c 1c8d6735 5e1af08a 8a3b8c2b .+....g5^....;.+
│ │ │ -  0x00848250 3883bdb5 85ba3b05 393c1e0a 3c96608d 8.....;.9<..<.`.
│ │ │ -  0x00848260 06d57d5a 8a25e3b4 9793b6a8 b4ff9cdf ..}Z.%..........
│ │ │ -  0x00848270 303c26e3 95877a56 72a15cab eebb8003 0<&...zVr.\.....
│ │ │ -  0x00848280 88138944 b0af99a8 102fb047 b019af60 ...D...../.G...`
│ │ │ -  0x00848290 7b40f5fe ad78cf81 47623a6f e2890996 {@...x..Gb:o....
│ │ │ -  0x008482a0 d8fe2327 3c6090d3 728f9161 0a71b9e4 ..#'<`..r..a.q..
│ │ │ -  0x008482b0 30ac53d1 c3d3a256 1b88f16e d6fb60cf 0.S....V...n..`.
│ │ │ -  0x008482c0 8079f266 bf3352c6 99e6fb4c a1363799 .y.f.3R....L.67.
│ │ │ -  0x008482d0 41bd3cc5 68434c74 08dd2613 5513994f A.<.hCLt..&.U..O
│ │ │ -  0x008482e0 f239d29a 3927cb63 5cd4025e a136029c .9..9'.c\..^.6..
│ │ │ -  0x008482f0 38df82ef 7242594e 708471b3 69be92a0 8...rBYNp.q.i...
│ │ │ -  0x00848300 5f6be264 86520cdc 7f5cd4b9 c981a70d _k.d.R...\......
│ │ │ -  0x00848310 4ffe20ea 3467b199 df730597 1cf06ff5 O. .4g...s....o.
│ │ │ -  0x00848320 0e85ce39 f0c34435 b269cef6 9136f0b0 ...9..D5.i...6..
│ │ │ -  0x00848330 892a67b2 84413792 2563af50 bb73feb9 .*g..A7.%c.P.s..
│ │ │ -  0x00848340 c92ee077 ac16b1fa 33100a7e 351027a7 ...w....3..~5.'.
│ │ │ -  0x00848350 9e03f902 79961289 5cc31989 b61083d5 ....y...\.......
│ │ │ -  0x00848360 e20e2d67 9f36e6e7 874c5fdc 77ccf1e3 ..-g.6...L_.w...
│ │ │ -  0x00848370 445b74dc 2fb3fbe6 f38ea16c 6bbb478f D[t./......lk.G.
│ │ │ -  0x00848380 9d5dd04f b9ec7cda 9a4f7257 a604ee77 .].O..|..OrW...w
│ │ │ -  0x00848390 c6ae1b7f 99018718 c09949b6 7cfae46a ..........I.|..j
│ │ │ -  0x008483a0 4f0fd28a 7f4ce0ac 445f88db e56219ac O....L..D_...b..
│ │ │ -  0x008483b0 762e5ace 64dbd83d e6e6f82e 8377da22 v.Z.d..=.....w."
│ │ │ -  0x008483c0 e5b52717 e4a0558e 9c42c6ed 7fbe8cef ..'...U..B......
│ │ │ -  0x008483d0 127dd1d9 98e3b9ad 2fa65d79 273bf2f8 .}....../.]y';..
│ │ │ -  0x008483e0 0e999fef 03cd7b44 cbb9b859 2de65dd9 ......{D...Y-.].
│ │ │ -  0x008483f0 6b3ccb71 e4f1bdbb e4dce4cb 4cde1b79 k<.q........L..y
│ │ │ -  0x00848400 bc51768f c912ece0 ee220d75 9e976398 .Qv......".u..c.
│ │ │ -  0x00848410 fb69a371 8fdb933d 8f557b32 3c1ce4e0 .i.q...=.U{2<...
│ │ │ -  0x00848420 5b3c1c20 38eb31c7 b75d994e cbf3a139 [<. 8.1..].N...9
│ │ │ -  0x00848430 f8d851f2 9a4f0338 b7d166b2 ad3d3d20 ..Q..O.8..f..== 
│ │ │ -  0x00848440 63e73ae6 d383abee eee2a58a 9cd359d1 c.:...........Y.
│ │ │ -  0x00848450 c3c6e036 1bc3bbdf 58b38a6f 7772b22c ...6....X..owr.,
│ │ │ -  0x00848460 ce85a8b6 48a9bae8 6ed9bcf1 1d5d2ea6 ....H...n....]..
│ │ │ -  0x00848470 8e3c7ee8 181439e4 093bf278 99ad38f4 .<~...9..;.x..8.
│ │ │ -  0x00848480 0a8ffcf9 e1b901fb f317ba7f 66e76392 ............f.c.
│ │ │ -  0x00848490 70abf084 5be6c27f 3fb444f4 ef96e7b7 p...[...?.D.....
│ │ │ -  0x008484a0 432bb0f4 b872701a a46f1e93 1efef4ad C+...rp..o......
│ │ │ -  0x008484b0 f2adf71b 87bf2faf 0e6acbd3 cffa91ad ....../..j......
│ │ │ -  0x008484c0 e1bbc9ce 3b3b13a5 49143beb ec20b2c7 ....;;..I.;.. ..
│ │ │ -  0x008484d0 fe38fcf5 1fd436a9 2d2f6dc7 2b911efe .8....6.-/m.+...
│ │ │ -  0x008484e0 22aef57d 87d49573 dae3e971 d5d84b47 "..}...s...q..KG
│ │ │ -  0x008484f0 e33f7c0e 0bc35e1a 0facdffa 73a6cb07 .?|...^.....s...
│ │ │ -  0x00848500 f25fffdf 1fbfbd6b 157f2881 f520703c ._.....k..(.. p<
│ │ │ -  0x00848510 7bfea0fc 570f82b6 d931bac2 fad66823 {...W....1....h#
│ │ │ -  0x00848520 4ebf453c 7f7b6544 d1d54e0f 7efbe37f N.E<.{eD..N.~...
│ │ │ -  0x00848530 0700fd53 26aef038 00003c73 76672078 ...S&..8..<svg x
│ │ │    0x00848540 6d6c6e73 3d226874 74703a2f 2f777777 mlns="http://www
│ │ │    0x00848550 2e77332e 6f72672f 32303030 2f737667 .w3.org/2000/svg
│ │ │    0x00848560 22207769 6474683d 22343530 22206865 " width="450" he
│ │ │    0x00848570 69676874 3d223830 223e3c70 61746820 ight="80"><path
│ │ │    0x00848580 66696c6c 3d226e6f 6e652220 7374726f fill="none" stro
│ │ │    0x00848590 6b653d22 23643138 62386422 20737472 ke="#d18b8d" str
│ │ │    0x008485a0 6f6b652d 64617368 61727261 793d2231 oke-dasharray="1
│ │ │ @@ -45336,16 +45336,16 @@
[snip]
│ │ │ @@ -48426,16 +48426,16 @@
│ │ │    0x008ad270 6fe3b6d2 e8efe7af d0d9a240 db137bf5 o..........@..{.
│ │ │    0x008ad280 74fcc017 7cde389b d5c2929b 8db359e7 t...|.8.......Y.
│ │ │    0x008ad290 dce24296 685bb22c 097ac4af 2ffffbc5 ..B.h[.,.z../...
│ │ │    0x008ad2a0 5094443d eda4e7de 1617e9a2 b12d0d87 P.D=.........-..
│ │ │    0x008ad2b0 c3e17038 1c0e871f 7ffb2733 5d9901b3 ..p8......'3]...
│ │ │    0x008ad2c0 306dc498 01a3319e e6878cbb 60ee83d5 0m....1.....`...
│ │ │    0x008ad2d0 d65c84fb 36338c42 77a385a6 aed9f69e .\..63.Bw.......
│ │ │ +  0x008ad2e0 592207f9 5a880c46 0b199eed 739dbed0 Y"..Z..F....s...
│ │ │ +  0x008ad2f0 616e95e9 bf589665 995fae5d d7374c07 an...X.e._.].7L.
│ │ │ -  0x008ad2e0 592207f9 5a880c46 0b1956ea f3977d81 Y"..Z..F..V...}.
│ │ │ -  0x008ad2f0 656e95e9 bf589665 995fae5d d7374c07 en...X.e._.].7L.
│ │ │    0x008ad300 433c38e6 33f203cd 66a6e606 fd7ac18c C<8.3...f....z..
│ │ │    0x008ad310 268c3a99 32ca6424 7f9667cc 6f1f7fd2 &.:.2.d$..g.o...
│ │ │    0x008ad320 3cefb842 e67215f6 3996fd79 b0d1fca5 <..B.r..9..y....
│ │ │    0x008ad330 e9f4d9c1 c6745a5b d308577d 8167bddd .....tZ[..W}.g..
│ │ │    0x008ad340 c0d30cc3 74967d76 e0b98119 9aaed3f7 ....t.}v........
│ │ │    0x008ad350 91ad85e6 331ac470 50fe65ee 1afbb6e6 ....3..pP.e.....
│ │ │    0x008ad360 792de4fb ae7f9c6b fa7ae9bb 9163f47f y-.....k.z...c..
│ │ │ @@ -49025,15 +49025,15 @@
│ │ │    0x008af7e0 164ad55d 651946c1 57db1442 7cc9964e .J.]e.F.W..B|..N
│ │ │    0x008af7f0 92649990 932358d9 81d4ca33 c785aac9 .d...#X....3....
│ │ │    0x008af800 39e32c34 9dbf14b8 0fb9f3e7 528962c0 9.,4........R.b.
│ │ │    0x008af810 59e8e20a 08720d38 753df945 1928bd34 Y....r.8u=.E.(.4
│ │ │    0x008af820 9c767263 26fde3e3 6f3f3171 80aaa279 .vrc&...o?1q...y
│ │ │    0x008af830 9ee92c1f be8dff4b f3bc163b 677bf38e ..,....K...;g{..
│ │ │    0x008af840 6eb48c4b 49432cdb 6deb41d0 de68de6f n..KIC,.m.A..h.o
│ │ │ +  0x008af850 1fffcf00 78e0040e d6c00000 89504e47 ....x........PNG
│ │ │ -  0x008af850 1fffcf00 2b6f98c3 d6c00000 89504e47 ....+o.......PNG
│ │ │    0x008af860 0d0a1a0a 0000000d 49484452 00000536 ........IHDR...6
│ │ │    0x008af870 000002ee 08030000 00a33eb9 c6000000 ..........>.....
│ │ │    0x008af880 66504c54 45fcfcfa ffd4546a 5957896f fPLTE.....TjYW.o
│ │ │    0x008af890 665d4f4e 5246462d 26263333 33231c1d f]ONRFF-&&333#..
│ │ │    0x008af8a0 16111179 645f9779 6eff8c9f 443b3cfe ...yd_.yn...D;<.
│ │ │    0x008af8b0 a087ffcc 5cffbb6e ffc465ff b178fe9c ....\..n..e..x..
│ │ │    0x008af8c0 8dfb9089 f97b8fff 9299ffa9 81ffcc91 .....{..........
```
### Notify maintainers

@ungeskriptet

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
GitHub: https://github.com/NixOS/nixpkgs/issues/606139
