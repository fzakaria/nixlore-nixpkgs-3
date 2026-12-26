From: "rntpts" <rntpts@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unreproducible Package: mozillavpn
Date: Sat, 26 Dec 2026 12:47:10 +0000
Message-ID: <607629@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/607629
X-GitHub-Login: rntpts
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs Revision

d16b7cc1493122894f6b341ba8e0da0fe54839cb

### Introduction

Building **mozillavpn** multiple times does not yield bit-by-bit identical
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
nix-build '<nixpkgs>' -A mozillavpn && nix-build '<nixpkgs>' -A mozillavpn --check --keep-failed
```
Or using the new command line style:
```
nix build nixpkgs#mozillavpn && nix build nixpkgs#mozillavpn --rebuild --keep-failed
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
nix-store --read-log $(nix-instantiate '<nixpkgs>' -A mozillavpn)
```
Or with the new command line style:
```
nix log $(nix path-info --derivation nixpkgs#mozillavpn)
```
### Diffoscope log
```console
--- /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0
+++ /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0.check
│   --- /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0/bin
├── +++ /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0.check/bin
│ │   --- /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0/bin/.mozillavpn-wrapped
│ ├── +++ /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0.check/bin/.mozillavpn-wrapped
│ │ ├── strings --all --bytes=8 {}
│ │ │┄ Ordering differences only
│ │ │ @@ -8019,28 +8019,28 @@
│ │ │  Reset button selection
│ │ │  contentItem
│ │ │  English (US)
│ │ │  mozillavpn
│ │ │  localizedLanguageName
│ │ │  nativeLanguageName
│ │ │  isRightToLeft
│ │ │ +British English
│ │ │ +Sicilianu
│ │ │ +Norsk (bokm
│ │ │ +interlingua
│ │ │ +Nederlands
│ │ │ +s europeu
│ │ │  hornjoserb
│ │ │ -s europeu
│ │ │  ol de Chile
│ │ │ +Canadian English
│ │ │ +Indonesia
│ │ │ -interlingua
│ │ │ -Nederlands
│ │ │ -Norsk (bokm
│ │ │ -Sicilianu
│ │ │ -British English
│ │ │ -dolnoserb
│ │ │ -Italiano
│ │ │  Norsk (nynorsk)
│ │ │  ol de Argentina
│ │ │ +Italiano
│ │ │ +dolnoserb
│ │ │ -Indonesia
│ │ │ -Canadian English
│ │ │  Language below threshold:
│ │ │  completeness:
│ │ │   (stage only:
│ │ │  Loading fallback locale:
│ │ │  Loading language:
│ │ │  Supported languages:
│ │ │  System language codes:
│ │ ├── objdump --line-numbers --disassemble --demangle --reloc --no-show-raw-insn --section=.text {}
│ │ │ @@ -96281,344 +96281,344 @@
│ │ │  	push   %rbx
│ │ │  	lea    -0x5000(%rsp),%r11
│ │ │  	sub    $0x1000,%rsp
│ │ │  	orb    $0x0,(%rsp)
│ │ │  	cmp    %r11,%rsp
│ │ │  	jne    164971 <__static_initialization_and_destruction_0()+0x11>
│ │ │  	sub    $0x568,%rsp
│ │ │ +	lea    0x7d0a0f(%rip),%rsi        
│ │ │ -	lea    0x7d0a64(%rip),%rsi        
│ │ │  	mov    %fs:0x28,%r12
│ │ │  	mov    %r12,-0x28(%rbp)
│ │ │  	lea    -0x5550(%rbp),%r12
│ │ │  	mov    %r12,%rdi
│ │ │  	call   23d4e0 <QString::QString(char const*)>
│ │ │  	lea    0x7cab2f(%rip),%rsi
│ │ │  	lea    -0x5538(%rbp),%rdi
│ │ │  	call   23d4e0 <QString::QString(char const*)>
│ │ │ +	lea    0x7d0913(%rip),%rsi        
│ │ │ -	lea    0x7d0b18(%rip),%rsi        
│ │ │  	lea    -0x5520(%rbp),%rdi
[snip]
│ │ │  	lea    -0x4bc0(%rbp),%rdi
│ │ │  	call   23d4e0 <QString::QString(char const*)>
│ │ │  	lea    -0x4ba8(%rbp),%rdi
│ │ │ +	lea    0x7ca58e(%rip),%rsi        
│ │ │ -	lea    0x7ca594(%rip),%rsi        
│ │ │  	call   23d4e0 <QString::QString(char const*)>
│ │ │  	mov    %r12,%rsi
│ │ │  	mov    $0x34,%edx
│ │ │  	lea    0x1055429(%rip),%rdi
│ │ │  	call   26afe0 <QMap<QString, QString>::QMap(std::initializer_list<std::pair<QString, QString> >)>
│ │ │  	lea    -0x4bc0(%rbp),%rbx
│ │ │  	jmp    1651c4 <__static_initialization_and_destruction_0()+0x864>
│ │ ├── readelf --wide --decompress --hex-dump=.rodata {}
│ │ │ @@ -1098,52 +1098,52 @@
│ │ │    0x0092f470 6e00636f 6e74656e 74497465 6d00456e n.contentItem.En
│ │ │    0x0092f480 676c6973 68202855 53290048 616e7400 glish (US).Hant.
│ │ │    0x0092f490 48616e73 007a6800 3a2f6931 386e006d Hans.zh.:/i18n.m
│ │ │    0x0092f4a0 6f7a696c 6c617670 6e006c6f 63616c69 ozillavpn.locali
│ │ │    0x0092f4b0 7a65644c 616e6775 6167654e 616d6500 zedLanguageName.
│ │ │    0x0092f4c0 6e617469 76654c61 6e677561 67654e61 nativeLanguageNa
│ │ │    0x0092f4d0 6d650069 73526967 6874546f 4c656674 me.isRightToLeft
│ │ │ +  0x0092f4e0 00657370 61c3b16f 6c206465 204dc3a9 .espa..ol de M..
│ │ │ +  0x0092f4f0 7869636f 00d0b1d1 8ad0bbd0 b3d0b0d1 xico............
│ │ │ +  0x0092f500 80d181d0 bad0b800 42726974 69736820 ........British 
│ │ │ +  0x0092f510 456e676c 69736800 53696369 6c69616e English.Sicilian
│ │ │ +  0x0092f520 75006d61 67796172 00506f6c 736b6900 u.magyar.Polski.
│ │ │ +  0x0092f530 d981d8a7 d8b1d8b3 db8c00e0 a8aae0a9 ................
│ │ │ +  0x0092f540 b0e0a89c e0a8bee0 a8ace0a9 8000c48d ................
│ │ │ +  0x0092f550 65c5a174 696e6100 43796d72 61656700 e..tina.Cymraeg.
│ │ │ +  0x0092f560 4e6f7273 6b202862 6f6b6dc3 a56c2900 Norsk (bokm..l).
│ │ │ +  0x0092f570 696e7465 726c696e 67756100 4e656465 interlingua.Nede
│ │ │ +  0x0092f580 726c616e 64730070 6f727475 6775c3aa rlands.portugu..
│ │ │ +  0x0092f590 73206575 726f7065 7500706f 72747567 s europeu.portug
│ │ │ +  0x0092f5a0 75c3aa73 00667261 6ec3a761 69730068 u..s.fran..ais.h
│ │ │ +  0x0092f5b0 6f726e6a 6f736572 62c5a1c4 87696e61 ornjoserb....ina
│ │ │ +  0x0092f5c0 00657370 61c3b16f 6c206465 20436869 .espa..ol de Chi
│ │ │ +  0x0092f5d0 6c650073 68716970 00737665 6e736b61 le.shqip.svenska
│ │ │ +  0x0092f5e0 00e0b984 e0b897e0 b8a20046 75726c61 ...........Furla
│ │ │ +  0x0092f5f0 6e00e0ba a5e0bab2 e0baa700 ce95cebb n...............
│ │ │ +  0x0092f600 cebbceb7 cebdceb9 cebaceac 0043616e .............Can
│ │ │ +  0x0092f610 61646961 6e20456e 676c6973 6800d183 adian English...
│ │ │ +  0x0092f620 d0bad180 d0b0d197 d0bdd181 d18cd0ba ................
│ │ │ +  0x0092f630 d0b000e6 97a5e69c ace8aa9e 00446575 .............Deu
│ │ │ +  0x0092f640 74736368 005469e1 babf6e67 205669e1 tsch.Ti...ng Vi.
│ │ │ +  0x0092f650 bb877400 65737061 c3b16f6c 00436f72 ..t.espa..ol.Cor
│ │ │ +  0x0092f660 73750049 6e646f6e 65736961 00d180d1 su.Indonesia....
│ │ │ +  0x0092f670 83d181d1 81d0bad0 b8d0b900 ed959cea ................
│ │ │ +  0x0092f680 b5adec96 b4007375 6f6d6900 736c6f76 ......suomi.slov
│ │ │ +  0x0092f690 656ec5a1 c48d696e 61004e6f 72736b20 en....ina.Norsk 
│ │ │ +  0x0092f6a0 286e796e 6f72736b 2900d0a1 d180d0bf (nynorsk).......
│ │ │ +  0x0092f6b0 d181d0ba d0b80046 7279736b 00457370 .......Frysk.Esp
│ │ │ +  0x0092f6c0 61c3b16f 6c206465 20417267 656e7469 a..ol de Argenti
│ │ │ +  0x0092f6d0 6e610049 74616c69 616e6f00 526f6dc3 na.Italiano.Rom.
│ │ │ +  0x0092f6e0 a26ec483 00e6ada3 e9ab94e4 b8ade696 .n..............
│ │ │ +  0x0092f6f0 87004461 6e736b00 c3ad736c 656e736b ..Dansk...slensk
│ │ │ +  0x0092f700 6100646f 6c6e6f73 657262c5 a1c48769 a.dolnoserb....i
│ │ │ +  0x0092f710 6e6100e7 ae80e4bd 93e4b8ad e6968700 na..............
│ │ │ +  0x0092f720 54c3bc72 6bc3a765 00736c6f 76656ec4 T..rk..e.sloven.
│ │ │ +  0x0092f730 8d696e61 00555344 00474250 00c2a300 .ina.USD.GBP....
│ │ │ -  0x0092f4e0 00686f72 6e6a6f73 657262c5 a1c48769 .hornjoserb....i
│ │ │ -  0x0092f4f0 6e610070 6f727475 6775c3aa 73206575 na.portugu..s eu
│ │ │ -  0x0092f500 726f7065 7500d981 d8a7d8b1 d8b3db8c ropeu...........
│ │ │ -  0x0092f510 00706f72 74756775 c3aa7300 c48d65c5 .portugu..s...e.
│ │ │ -  0x0092f520 a174696e 61004379 6d726165 67006573 .tina.Cymraeg.es
│ │ │ -  0x0092f530 7061c3b1 6f6c2064 65204368 696c6500 pa..ol de Chile.
│ │ │ -  0x0092f540 696e7465 726c696e 67756100 4e656465 interlingua.Nede
│ │ │ -  0x0092f550 726c616e 64730066 72616ec3 a7616973 rlands.fran..ais
│ │ │ -  0x0092f560 00e0a8aa e0a9b0e0 a89ce0a8 bee0a8ac ................
│ │ │ -  0x0092f570 e0a98000 4e6f7273 6b202862 6f6b6dc3 ....Norsk (bokm.
│ │ │ -  0x0092f580 a56c2900 d0b1d18a d0bbd0b3 d0b0d180 .l).............
│ │ │ -  0x0092f590 d181d0ba d0b80053 6963696c 69616e75 .......Sicilianu
│ │ │ -  0x0092f5a0 00657370 61c3b16f 6c206465 204dc3a9 .espa..ol de M..
│ │ │ -  0x0092f5b0 7869636f 00427269 74697368 20456e67 xico.British Eng
│ │ │ -  0x0092f5c0 6c697368 006d6167 79617200 506f6c73 lish.magyar.Pols
│ │ │ -  0x0092f5d0 6b6900d0 a1d180d0 bfd181d0 bad0b800 ki..............
│ │ │ -  0x0092f5e0 736c6f76 656ec5a1 c48d696e 6100e7ae sloven....ina...
│ │ │ -  0x0092f5f0 80e4bd93 e4b8ade6 96870064 6f6c6e6f ...........dolno
│ │ │ -  0x0092f600 73657262 c5a1c487 696e6100 526f6dc3 serb....ina.Rom.
│ │ │ -  0x0092f610 a26ec483 00497461 6c69616e 6f004461 .n...Italiano.Da
│ │ │ -  0x0092f620 6e736b00 4e6f7273 6b20286e 796e6f72 nsk.Norsk (nynor
│ │ │ -  0x0092f630 736b2900 c3ad736c 656e736b 61004672 sk)...slenska.Fr
│ │ │ -  0x0092f640 79736b00 45737061 c3b16f6c 20646520 ysk.Espa..ol de 
│ │ │ -  0x0092f650 41726765 6e74696e 6100e6ad a3e9ab94 Argentina.......
│ │ │ -  0x0092f660 e4b8ade6 96870073 6c6f7665 6ec48d69 .......sloven..i
│ │ │ -  0x0092f670 6e610054 c3bc726b c3a76500 e0b984e0 na.T..rk..e.....
│ │ │ -  0x0092f680 b897e0b8 a2006573 7061c3b1 6f6c0073 ......espa..ol.s
│ │ │ -  0x0092f690 68716970 00e0baa5 e0bab2e0 baa700ce hqip............
│ │ │ -  0x0092f6a0 95cebbce bbceb7ce bdceb9ce baceac00 ................
│ │ │ -  0x0092f6b0 d183d0ba d180d0b0 d197d0bd d181d18c ................
│ │ │ -  0x0092f6c0 d0bad0b0 005469e1 babf6e67 205669e1 .....Ti...ng Vi.
│ │ │ -  0x0092f6d0 bb877400 e697a5e6 9cace8aa 9e004465 ..t...........De
│ │ │ -  0x0092f6e0 75747363 6800436f 72737500 7376656e utsch.Corsu.sven
│ │ │ -  0x0092f6f0 736b6100 496e646f 6e657369 61004361 ska.Indonesia.Ca
│ │ │ -  0x0092f700 6e616469 616e2045 6e676c69 736800d1 nadian English..
│ │ │ -  0x0092f710 80d183d1 81d181d0 bad0b8d0 b900ed95 ................
│ │ │ -  0x0092f720 9ceab5ad ec96b400 4675726c 616e0073 ........Furlan.s
│ │ │ -  0x0092f730 756f6d69 00555344 00474250 00c2a300 uomi.USD.GBP....
│ │ │    0x0092f740 4e5a4400 4e5a2400 4d595200 53474400 NZD.NZ$.MYR.SGD.
│ │ │    0x0092f750 53240043 41440043 41240045 555200e2 S$.CAD.CA$.EUR..
│ │ │    0x0092f760 82ac0043 48460053 454b006b 7200504c ...CHF.SEK.kr.PL
│ │ │    0x0092f770 4e007ac5 8200444b 4b00435a 4b004bc4 N.z...DKK.CZK.K.
│ │ │    0x0092f780 8d004855 46004674 0042474e 00d0bbd0 ..HUF.Ft.BGN....
│ │ │    0x0092f790 b200524f 4e006c65 69002e71 6d002531 ..RON.lei..qm.%1
│ │ │    0x0092f7a0 25004c61 6e677561 67652062 656c6f77 %.Language below
│ │ ├── readelf --wide --decompress --hex-dump=.gcc_except_table {}
│ │ │ @@ -2136,55 +2136,55 @@
│ │ │    0x010f5348 3e360500 005305d8 0b006e05 d00b007e >6...S....n....~
│ │ │    0x010f5358 10e00b00 b1019401 d00b00e0 0305f00b ................
│ │ │    0x010f5368 00a10405 f80b00f1 0505c80b 008d0605 ................
│ │ │    0x010f5378 f00b00ee 0705d00b 009c0905 e80b00ff ................
│ │ │    0x010f5388 ff010432 050000ff ff01cc2e 46050000 ...2........F...
│ │ │    0x010f5398 5905b6e6 01006c05 aee60100 7f05a6e6 Y.....l.........
│ │ │    0x010f53a8 01009201 059ee601 00a50105 96e60100 ................
│ │ │ +  0x010f53b8 b801058e e60100cb 010586e6 0100de01 ................
│ │ │ +  0x010f53c8 05fee501 00f10105 f6e50100 840205ee ................
│ │ │ +  0x010f53d8 e5010097 0205e6e5 0100aa02 05dee501 ................
│ │ │ +  0x010f53e8 00bd0205 d6e50100 d00205ce e50100e3 ................
│ │ │ +  0x010f53f8 0205c6e5 0100fb02 05bee501 00930305 ................
│ │ │ +  0x010f5408 b6e50100 a60305ae e50100b9 0305a6e5 ................
│ │ │ +  0x010f5418 0100cc03 059ee501 00df0305 96e50100 ................
│ │ │ +  0x010f5428 f203058e e5010085 040586e5 01009804 ................
│ │ │ +  0x010f5438 05fee401 00ab0405 f6e40100 be0405ee ................
│ │ │ +  0x010f5448 e40100d1 0405e6e4 0100e404 05dee401 ................
│ │ │ +  0x010f5458 00f70405 d6e40100 8f0505ce e40100a7 ................
│ │ │ -  0x010f53b8 b801058e e60100cb 010586e6 0100e301 ................
│ │ │ -  0x010f53c8 05fee501 00fb0105 f6e50100 8e0205ee ................
│ │ │ -  0x010f53d8 e50100a1 0205e6e5 0100b402 05dee501 ................
│ │ │ -  0x010f53e8 00c70205 d6e50100 da0205ce e50100ed ................
│ │ │ -  0x010f53f8 0205c6e5 01008003 05bee501 00930305 ................
│ │ │ -  0x010f5408 b6e50100 ab0305ae e50100c3 0305a6e5 ................
│ │ │ -  0x010f5418 0100d603 059ee501 00e90305 96e50100 ................
│ │ │ -  0x010f5428 fc03058e e501008f 040586e5 0100a204 ................
│ │ │ -  0x010f5438 05fee401 00b50405 f6e40100 c80405ee ................
│ │ │ -  0x010f5448 e40100db 0405e6e4 0100ee04 05dee401 ................
│ │ │ -  0x010f5458 00810505 d6e40100 940505ce e40100a7 ................
│ │ │    0x010f5468 0505c6e4 0100ba05 05bee401 00cd0505 ................
│ │ │    0x010f5478 b6e40100 e00505ae e40100f3 0505a6e4 ................
│ │ │    0x010f5488 01008606 059ee401 00990605 96e40100 ................
│ │ │    0x010f5498 ac06058e e40100bf 060586e4 0100d206 ................
│ │ │ +  0x010f54a8 05fee301 00e50605 f6e30100 fd0605ee ................
│ │ │ +  0x010f54b8 e3010095 0705e6e3 0100a807 05dee301 ................
│ │ │ +  0x010f54c8 00bb0705 d6e30100 d30705ce e30100eb ................
│ │ │ +  0x010f54d8 0705c6e3 0100fe07 05bee301 00910805 ................
│ │ │ +  0x010f54e8 b6e30100 a40805ae e30100b7 0805a6e3 ................
│ │ │ +  0x010f54f8 0100ca08 059ee301 00dd0805 96e30100 ................
│ │ │ +  0x010f5508 f508058e e301008d 090586e3 0100a009 ................
│ │ │ +  0x010f5518 05fee201 00b30905 f6e20100 c60905ee ................
│ │ │ +  0x010f5528 e20100d9 0905e6e2 0100ec09 05dee201 ................
│ │ │ +  0x010f5538 00ff0905 d6e20100 920a05ce e20100a5 ................
│ │ │ +  0x010f5548 0a05c6e2 0100bd0a 05bee201 00d50a05 ................
│ │ │ +  0x010f5558 b6e20100 e80a05ae e20100fb 0a05a6e2 ................
│ │ │ +  0x010f5568 0100930b 059ee201 00ab0b05 96e20100 ................
│ │ │ +  0x010f5578 be0b058e e20100d1 0b0586e2 0100e40b ................
│ │ │ +  0x010f5588 05fee101 00f70b05 f6e10100 8a0c05ee ................
│ │ │ +  0x010f5598 e101009d 0c05e6e1 0100b00c 05dee101 ................
│ │ │ +  0x010f55a8 00c30c05 d6e10100 d60c05ce e10100e9 ................
│ │ │ +  0x010f55b8 0c05c6e1 0100fc0c 05bee101 008f0d05 ................
│ │ │ +  0x010f55c8 b6e10100 a20d05ae e10100b5 0d05a6e1 ................
│ │ │ +  0x010f55d8 0100c80d 059ee101 00db0d05 96e10100 ................
│ │ │ +  0x010f55e8 ee0d058e e1010081 0e0586e1 0100940e ................
│ │ │ +  0x010f55f8 05fee001 00a70e05 f6e00100 ba0e05ee ................
│ │ │ +  0x010f5608 e00100cd 0e05e6e0 0100e50e 05dee001 ................
│ │ │ +  0x010f5618 00fd0e05 d6e00100 900f05ce e00100a3 ................
│ │ │ +  0x010f5628 0f05c6e0 0100b60f 05bee001 00c90f05 ................
│ │ │ +  0x010f5638 a6e00100 dc0f059e e00100ef 0f0596e0 ................
│ │ │ -  0x010f54a8 05fee301 00e50605 f6e30100 f80605ee ................
│ │ │ -  0x010f54b8 e301008b 0705e6e3 01009e07 05dee301 ................
│ │ │ -  0x010f54c8 00b10705 d6e30100 c40705ce e30100d7 ................
│ │ │ -  0x010f54d8 0705c6e3 0100ea07 05bee301 00fd0705 ................
│ │ │ -  0x010f54e8 b6e30100 900805ae e30100a3 0805a6e3 ................
│ │ │ -  0x010f54f8 0100b608 059ee301 00c90805 96e30100 ................
│ │ │ -  0x010f5508 dc08058e e30100ef 080586e3 01008709 ................
│ │ │ -  0x010f5518 05fee201 009f0905 f6e20100 b20905ee ................
│ │ │ -  0x010f5528 e20100c5 0905e6e2 0100d809 05dee201 ................
│ │ │ -  0x010f5538 00eb0905 d6e20100 fe0905ce e2010091 ................
│ │ │ -  0x010f5548 0a05c6e2 0100a40a 05bee201 00b70a05 ................
│ │ │ -  0x010f5558 b6e20100 ca0a05ae e20100dd 0a05a6e2 ................
│ │ │ -  0x010f5568 0100f00a 059ee201 00830b05 96e20100 ................
│ │ │ -  0x010f5578 9b0b058e e20100b3 0b0586e2 0100c60b ................
│ │ │ -  0x010f5588 05fee101 00d90b05 f6e10100 ec0b05ee ................
│ │ │ -  0x010f5598 e10100ff 0b05e6e1 0100970c 05dee101 ................
│ │ │ -  0x010f55a8 00af0c05 d6e10100 c20c05ce e10100d5 ................
│ │ │ -  0x010f55b8 0c05c6e1 0100e80c 05bee101 00fb0c05 ................
│ │ │ -  0x010f55c8 b6e10100 8e0d05ae e10100a1 0d05a6e1 ................
│ │ │ -  0x010f55d8 0100b90d 059ee101 00d10d05 96e10100 ................
│ │ │ -  0x010f55e8 e40d058e e10100f7 0d0586e1 01008a0e ................
│ │ │ -  0x010f55f8 05fee001 009d0e05 f6e00100 b00e05ee ................
│ │ │ -  0x010f5608 e00100c3 0e05e6e0 0100db0e 05dee001 ................
│ │ │ -  0x010f5618 00f30e05 d6e00100 860f05ce e0010099 ................
│ │ │ -  0x010f5628 0f05c6e0 0100ac0f 05bee001 00bf0f05 ................
│ │ │ -  0x010f5638 a6e00100 d70f059e e00100ef 0f0596e0 ................
│ │ │    0x010f5648 01008210 058ee001 00951005 b6e00100 ................
│ │ │    0x010f5658 a81005ae e00100bb 100586e0 0100cf10 ................
│ │ │    0x010f5668 05fedf01 00e21105 f6df0100 ff1105ee ................
│ │ │    0x010f5678 df01009c 1205e6df 0100b912 05dedf01 ................
│ │ │    0x010f5688 00d61205 d6df0100 f31205ce df010090 ................
│ │ │    0x010f5698 1305c6df 0100ad13 05bedf01 00ca1305 ................
│ │ │    0x010f56a8 b6df0100 e71305ae df010084 1405a6df ................
│   --- /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0/share
├── +++ /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0.check/share
│ │   --- /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0/share/applications
│ ├── +++ /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0.check/share/applications
│ │ │   --- /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0/share/applications/org.mozilla.vpn.desktop
│ │ ├── +++ /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0.check/share/applications/org.mozilla.vpn.desktop
│ │ │┄ Ordering differences only
│ │ │ @@ -8,111 +8,111 @@
│ │ │  Terminal=false
│ │ │  StartupNotify=true
│ │ │  Encoding=UTF-8
│ │ │  Categories=Network;Security;
│ │ │  MimeType=x-scheme-handler/mozilla-vpn
│ │ │  StartupWMClass=mozillavpn
│ │ │
│ │ │ -Name[hsb]=Mozilla VPN
│ │ │ -Comment[hsb]=Spěšny, wěsty a lochko wužiwajomny VPN. Wot wuwiwarjow Firefox wuwity.
│ │ │ -Name[pt_PT]=Mozilla VPN
│ │ │ -Comment[pt_PT]=Uma VPN rápida, segura e fácil de usar. Criada pelos autores do Firefox.
│ │ │ +Name[es_MX]=Mozilla VPN
│ │ │ +Comment[es_MX]=Una VPN rápida, segura y fácil de usar. Creada por los autores de Firefox.
│ │ │ +Name[bg]=Mozilla VPN
│ │ │ +Comment[bg]=Бърз, сигурен и лесен за използване VPN. Създаден от разработчиците на Firefox.
│ │ │ +Name[en_GB]=Mozilla VPN
│ │ │ +Comment[en_GB]=A fast, secure and easy to use VPN. Built by the makers of Firefox.
│ │ │ +Name[scn]=Mozilla VPN
│ │ │ +Comment[scn]=Na manera lesta, sicura e fàcili di usari na VPN. Fatta dî criaturi di Firefox.
│ │ │ +Name[hu]=Mozilla VPN
│ │ │ +Comment[hu]=Gyors, biztonságos és könnyen használható VPN. A Firefox készítői által összeállítva.
│ │ │ +Name[pl]=Mozilla VPN
│ │ │ +Comment[pl]=Szybki, bezpieczny i łatwy w użyciu VPN. Zbudowany przez twórców Firefoksa.
│ │ │  Name[fa]=Mozilla VPN
│ │ │  Comment[fa]=VPN سریع، امن و آسان برای استفاده؛ ساخته‌شده توسط سازندگان Firefox.
│ │ │ -Name[pt_BR]=Mozilla VPN
│ │ │ -Comment[pt_BR]=Uma VPN rápida, segura e fácil de usar. Feita pelos criadores do Firefox.
│ │ │ +Name[pa_IN]=Mozilla VPN
│ │ │ +Comment[pa_IN]=ਤੇਜ਼, ਸੁਰੱਖਿਅਤ ਤੇ ਵਰਤੋਂ ਵਿੱਚ ਸੁਖਾਲਾ VPN ਹੈ। Firefox ਬਣਾਉਣ ਵਾਲਿਆਂ ਵੱਲੋਂ ਬਣਾਇਆ।
│ │ │  Name[cs]=Mozilla VPN
│ │ │  Comment[cs]=Rychlá, bezpečná a snadno použitelná VPN. Od tvůrců Firefoxu.
│ │ │  Name[cy]=Mozilla VPN
│ │ │  Comment[cy]=VPN cyflym, diogel a hawdd ei ddefnyddio. Adeiladwyd gan wneuthurwyr Firefox.
│ │ │ -Name[es_CL]=Mozilla VPN
│ │ │ -Comment[es_CL]=Un VPN rápido, seguro y fácil de usar. Desarrollado por los creadores de Firefox.
│ │ │ +Name[nb_NO]=Mozilla VPN
│ │ │ +Comment[nb_NO]=En rask, sikker og brukervennlig VPN. Bygget av skaperne av Firefox.
│ │ │  Name[ia]=Mozilla VPN
│ │ │  Comment[ia]=Producite per le autores de Firefox. Producite per le productores de Firefox.
│ │ │  Name[nl]=Mozilla VPN
│ │ │  Comment[nl]=Een snelle, veilige en eenvoudig te gebruiken VPN. Gebouwd door de makers van Firefox.
│ │ │ +Name[pt_PT]=Mozilla VPN
│ │ │ +Comment[pt_PT]=Uma VPN rápida, segura e fácil de usar. Criada pelos autores do Firefox.
│ │ │ +Name[pt_BR]=Mozilla VPN
│ │ │ +Comment[pt_BR]=Uma VPN rápida, segura e fácil de usar. Feita pelos criadores do Firefox.
│ │ │  Name[fr]=Mozilla VPN
│ │ │  Comment[fr]=Un VPN rapide, sûr et facile à utiliser. Conçu par les équipes de Firefox.
│ │ │ -Name[pa_IN]=Mozilla VPN
│ │ │ -Comment[pa_IN]=ਤੇਜ਼, ਸੁਰੱਖਿਅਤ ਤੇ ਵਰਤੋਂ ਵਿੱਚ ਸੁਖਾਲਾ VPN ਹੈ। Firefox ਬਣਾਉਣ ਵਾਲਿਆਂ ਵੱਲੋਂ ਬਣਾਇਆ।
│ │ │ +Name[hsb]=Mozilla VPN
│ │ │ +Comment[hsb]=Spěšny, wěsty a lochko wužiwajomny VPN. Wot wuwiwarjow Firefox wuwity.
│ │ │ +Name[es_CL]=Mozilla VPN
│ │ │ +Comment[es_CL]=Un VPN rápido, seguro y fácil de usar. Desarrollado por los creadores de Firefox.
│ │ │  Name[en]=Mozilla VPN
│ │ │  Comment[en]=A fast, secure and easy to use VPN. Built by the makers of Firefox.
│ │ │ -Name[nb_NO]=Mozilla VPN
│ │ │ -Comment[nb_NO]=En rask, sikker og brukervennlig VPN. Bygget av skaperne av Firefox.
│ │ │ -Name[bg]=Mozilla VPN
│ │ │ -Comment[bg]=Бърз, сигурен и лесен за използване VPN. Създаден от разработчиците на Firefox.
│ │ │ -Name[scn]=Mozilla VPN
│ │ │ -Comment[scn]=Na manera lesta, sicura e fàcili di usari na VPN. Fatta dî criaturi di Firefox.
│ │ │ -Name[es_MX]=Mozilla VPN
│ │ │ -Comment[es_MX]=Una VPN rápida, segura y fácil de usar. Creada por los autores de Firefox.
│ │ │ -Name[en_GB]=Mozilla VPN
│ │ │ -Comment[en_GB]=A fast, secure and easy to use VPN. Built by the makers of Firefox.
│ │ │ -Name[hu]=Mozilla VPN
│ │ │ -Comment[hu]=Gyors, biztonságos és könnyen használható VPN. A Firefox készítői által összeállítva.
│ │ │ -Name[pl]=Mozilla VPN
│ │ │ -Comment[pl]=Szybki, bezpieczny i łatwy w użyciu VPN. Zbudowany przez twórców Firefoksa.
│ │ │ -Name[sr]=Mozilla VPN
│ │ │ -Comment[sr]=Брз, безбедан и лак за употребу ВПН. Направили су га творци Firefox-а.
│ │ │ -Name[sl]=Mozilla VPN
│ │ │ -Comment[sl]=Hiter, varen in enostaven VPN. Izdelek izdelovalcev Firefoxa.
│ │ │ -Name[kk]=Mozilla VPN
│ │ │ -Comment[kk]=A fast, secure and easy to use VPN. Built by the makers of Firefox.
│ │ │ -Name[zh_CN]=Mozilla VPN
│ │ │ -Comment[zh_CN]=高速、安全且易用的 VPN，Firefox 开发商荣誉出品。
│ │ │ -Name[dsb]=Mozilla VPN
│ │ │ -Comment[dsb]=Malsny, wěsty a lažko wužywajobny VPN. Wót wuwijarjow Firefox wuwity.
│ │ │ -Name[ro]=Mozilla VPN
│ │ │ -Comment[ro]=Un mod rapid, sigur și ușor de folosire a VPN-ului. Realizat de creatorii Firefox.
│ │ │ -Name[it]=Mozilla VPN
│ │ │ -Comment[it]=Una VPN veloce, sicura e facile da utilizzare. Realizzata dagli autori di Firefox.
│ │ │ -Name[da]=Mozilla VPN
│ │ │ -Comment[da]=Hurtig, sikker og brugervenlig VPN. Bygget af holdet bag Firefox.
│ │ │ -Name[nn_NO]=Mozilla VPN
│ │ │ -Comment[nn_NO]=Ein rask, sikker og brukarvennleg VPN. Bygd av skaparane av Firefox.
│ │ │ -Name[is]=Mozilla VPN
│ │ │ -Comment[is]=VPN-einkanetshugbúnaður sem vinnur hratt, öruggt og er auðveldur í notkun. Hannað af framleiðendum Firefox.
│ │ │ -Name[fy_NL]=Mozilla VPN
│ │ │ -Comment[fy_NL]=In rappe, feilige en maklik te brûken VPN. Boud troch de makkers fan Firefox.
│ │ │ -Name[es_AR]=Mozilla VPN
│ │ │ -Comment[es_AR]=Una VPN rápida, segura y fácil de usar. Hecha por los creadores de Firefox.
│ │ │ -Name[zh_TW]=Mozilla VPN
│ │ │ -Comment[zh_TW]=這是一套由 Firefox 的開發者打造，又快又安全，還方便使用的 VPN 軟體。
│ │ │ -Name[sk]=Mozilla VPN
│ │ │ -Comment[sk]=Rýchla, bezpečná a ľahko použiteľná VPN. Od tvorcov Firefoxu.
│ │ │ -Name[oc]=Mozilla VPN
│ │ │ -Comment[oc]=A fast, secure and easy to use VPN. Built by the makers of Firefox.
│ │ │ -Name[tr]=Mozilla VPN
│ │ │ -Comment[tr]=Hızlı, güvenli ve kullanımı kolay bir VPN. Firefox’un yapımcılarından.
│ │ │ -Name[th]=Mozilla VPN
│ │ │ -Comment[th]=VPN ที่รวดเร็ว ปลอดภัย และใช้งานง่าย สร้างขึ้นโดยผู้สร้าง Firefox
│ │ │ -Name[es_ES]=Mozilla VPN
│ │ │ -Comment[es_ES]=Una VPN rápida, segura y fácil de usar. Creada por los autores de Firefox.
│ │ │  Name[sq]=Mozilla VPN
│ │ │  Comment[sq]=Një VPN i shpejtë, i sigurt dhe i lehtë për t’u përdorur. Ndërtuar nga krijuesit e Firefox-it.
│ │ │ +Name[sv_SE]=Mozilla VPN
│ │ │ +Comment[sv_SE]=Ett snabbt, säkert och lättanvänt VPN. Byggt av skaparna av Firefox.
│ │ │ +Name[th]=Mozilla VPN
│ │ │ +Comment[th]=VPN ที่รวดเร็ว ปลอดภัย และใช้งานง่าย สร้างขึ้นโดยผู้สร้าง Firefox
│ │ │ +Name[fur]=Mozilla VPN
│ │ │ +Comment[fur]=Une VPN svelte, sigure e facile di doprâ. Fate dai autôrs di Firefox.
│ │ │  Name[lo]=Mozilla VPN
│ │ │  Comment[lo]=VPN ໄວ, ປອດໄພ ແລະ ໃຊ້ງ່າຍ. ສ້າງຂຶ້ນໂດຍຜູ້ຜະລິດ Firefox.
│ │ │  Name[el]=Mozilla VPN
│ │ │  Comment[el]=Ένα γρήγορο, ασφαλές και εύχρηστο VPN. Από τους δημιουργούς του Firefox.
│ │ │ +Name[en_CA]=Mozilla VPN
│ │ │ +Comment[en_CA]=A fast, secure and easy to use VPN. Built by the makers of Firefox.
│ │ │  Name[uk]=Mozilla VPN
│ │ │  Comment[uk]=Швидка, безпечна та проста у користуванні VPN. Створений виробниками Firefox.
│ │ │ -Name[vi]=Mozilla VPN
│ │ │ -Comment[vi]=Một VPN nhanh, an toàn và dễ sử dụng. Được xây dựng bởi các nhà sản xuất Firefox.
│ │ │  Name[ja]=Mozilla VPN
│ │ │  Comment[ja]=高速、安全で使いやすい VPN。 Firefox のメーカーにより構築されました。
│ │ │  Name[de]=Mozilla VPN
│ │ │  Comment[de]=Ein schnelles, sicheres und benutzerfreundliches VPN – entwickelt von den Machern von Firefox.
│ │ │ +Name[vi]=Mozilla VPN
│ │ │ +Comment[vi]=Một VPN nhanh, an toàn và dễ sử dụng. Được xây dựng bởi các nhà sản xuất Firefox.
│ │ │ +Name[es_ES]=Mozilla VPN
│ │ │ +Comment[es_ES]=Una VPN rápida, segura y fácil de usar. Creada por los autores de Firefox.
│ │ │  Name[co]=Mozilla VPN
│ │ │  Comment[co]=Una reta privata virtuale (VPN) rapida, assicurizata è faciule à impiegà. Cuncepita da l’autori di Firefox.
│ │ │ -Name[sv_SE]=Mozilla VPN
│ │ │ -Comment[sv_SE]=Ett snabbt, säkert och lättanvänt VPN. Byggt av skaparna av Firefox.
│ │ │  Name[id]=Mozilla VPN
│ │ │  Comment[id]=VPN yang cepat, aman, dan mudah digunakan. Dibuat oleh pembuat Firefox.
│ │ │ -Name[en_CA]=Mozilla VPN
│ │ │ -Comment[en_CA]=A fast, secure and easy to use VPN. Built by the makers of Firefox.
│ │ │  Name[ru]=Mozilla VPN
│ │ │  Comment[ru]=Быстрый, безопасный и простой в использовании VPN. Создан разработчиками Firefox.
│ │ │  Name[ko]=Mozilla VPN
│ │ │  Comment[ko]=빠르고 안전하며 사용하기 쉬운 VPN입니다. Firefox를 만든 사람들이 만들었습니다.
│ │ │ -Name[fur]=Mozilla VPN
│ │ │ -Comment[fur]=Une VPN svelte, sigure e facile di doprâ. Fate dai autôrs di Firefox.
│ │ │  Name[fi]=Mozilla VPN
│ │ │  Comment[fi]=Nopea, turvallinen ja helppokäyttöinen VPN. Firefoxin tekijöiden rakentama.
│ │ │ +Name[sl]=Mozilla VPN
│ │ │ +Comment[sl]=Hiter, varen in enostaven VPN. Izdelek izdelovalcev Firefoxa.
│ │ │ +Name[nn_NO]=Mozilla VPN
│ │ │ +Comment[nn_NO]=Ein rask, sikker og brukarvennleg VPN. Bygd av skaparane av Firefox.
│ │ │ +Name[sr]=Mozilla VPN
│ │ │ +Comment[sr]=Брз, безбедан и лак за употребу ВПН. Направили су га творци Firefox-а.
│ │ │ +Name[fy_NL]=Mozilla VPN
│ │ │ +Comment[fy_NL]=In rappe, feilige en maklik te brûken VPN. Boud troch de makkers fan Firefox.
│ │ │ +Name[kk]=Mozilla VPN
│ │ │ +Comment[kk]=A fast, secure and easy to use VPN. Built by the makers of Firefox.
│ │ │ +Name[es_AR]=Mozilla VPN
│ │ │ +Comment[es_AR]=Una VPN rápida, segura y fácil de usar. Hecha por los creadores de Firefox.
│ │ │ +Name[it]=Mozilla VPN
│ │ │ +Comment[it]=Una VPN veloce, sicura e facile da utilizzare. Realizzata dagli autori di Firefox.
│ │ │ +Name[ro]=Mozilla VPN
│ │ │ +Comment[ro]=Un mod rapid, sigur și ușor de folosire a VPN-ului. Realizat de creatorii Firefox.
│ │ │ +Name[zh_TW]=Mozilla VPN
│ │ │ +Comment[zh_TW]=這是一套由 Firefox 的開發者打造，又快又安全，還方便使用的 VPN 軟體。
│ │ │ +Name[da]=Mozilla VPN
│ │ │ +Comment[da]=Hurtig, sikker og brugervenlig VPN. Bygget af holdet bag Firefox.
│ │ │ +Name[is]=Mozilla VPN
│ │ │ +Comment[is]=VPN-einkanetshugbúnaður sem vinnur hratt, öruggt og er auðveldur í notkun. Hannað af framleiðendum Firefox.
│ │ │ +Name[dsb]=Mozilla VPN
│ │ │ +Comment[dsb]=Malsny, wěsty a lažko wužywajobny VPN. Wót wuwijarjow Firefox wuwity.
│ │ │ +Name[zh_CN]=Mozilla VPN
│ │ │ +Comment[zh_CN]=高速、安全且易用的 VPN，Firefox 开发商荣誉出品。
│ │ │ +Name[oc]=Mozilla VPN
│ │ │ +Comment[oc]=A fast, secure and easy to use VPN. Built by the makers of Firefox.
│ │ │ +Name[tr]=Mozilla VPN
│ │ │ +Comment[tr]=Hızlı, güvenli ve kullanımı kolay bir VPN. Firefox’un yapımcılarından.
│ │ │ +Name[sk]=Mozilla VPN
│ │ │ +Comment[sk]=Rýchla, bezpečná a ľahko použiteľná VPN. Od tvorcov Firefoxu.
│ │   --- /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0/share/metainfo
│ ├── +++ /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0.check/share/metainfo
│ │ │   --- /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0/share/metainfo/org.mozilla.vpn.metainfo.xml
│ │ ├── +++ /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0.check/share/metainfo/org.mozilla.vpn.metainfo.xml
│ │ │ │   --- /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0/share/metainfo/org.mozilla.vpn.metainfo.xml
│ │ │ ├── +++ /nix/store/swi49aw3zycsld6xvi723cda2nj89zcr-mozillavpn-2.41.0.check/share/metainfo/org.mozilla.vpn.metainfo.xml
│ │ │ │┄ Ordering differences only
│ │ │ │ @@ -1,116 +1,116 @@
│ │ │ │  <?xml version="1.0" encoding="utf-8"?>
│ │ │ │  <component type="desktop-application">
│ │ │ │    <id>org.mozilla.vpn</id>
│ │ │ │    <name>Mozilla VPN</name>
│ │ │ │    <summary>A fast, secure and easy to use VPN. Built by the makers of Firefox</summary>
│ │ │ │ -  <name xml:lang="hsb">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="hsb">Spěšny, wěsty a lochko wužiwajomny VPN. Wot wuwiwarjow Firefox wuwity.</summary>
│ │ │ │ -  <name xml:lang="pt-PT">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="pt-PT">Uma VPN rápida, segura e fácil de usar. Criada pelos autores do Firefox.</summary>
│ │ │ │ +  <name xml:lang="es-MX">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="es-MX">Una VPN rápida, segura y fácil de usar. Creada por los autores de Firefox.</summary>
│ │ │ │ +  <name xml:lang="bg">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="bg">Бърз, сигурен и лесен за използване VPN. Създаден от разработчиците на Firefox.</summary>
│ │ │ │ +  <name xml:lang="en-GB">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="en-GB">A fast, secure and easy to use VPN. Built by the makers of Firefox.</summary>
│ │ │ │ +  <name xml:lang="scn">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="scn">Na manera lesta, sicura e fàcili di usari na VPN. Fatta dî criaturi di Firefox.</summary>
│ │ │ │ +  <name xml:lang="hu">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="hu">Gyors, biztonságos és könnyen használható VPN. A Firefox készítői által összeállítva.</summary>
│ │ │ │ +  <name xml:lang="pl">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="pl">Szybki, bezpieczny i łatwy w użyciu VPN. Zbudowany przez twórców Firefoksa.</summary>
│ │ │ │    <name xml:lang="fa">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="fa">VPN سریع، امن و آسان برای استفاده؛ ساخته‌شده توسط سازندگان Firefox.</summary>
│ │ │ │ -  <name xml:lang="pt-BR">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="pt-BR">Uma VPN rápida, segura e fácil de usar. Feita pelos criadores do Firefox.</summary>
│ │ │ │ +  <name xml:lang="pa-IN">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="pa-IN">ਤੇਜ਼, ਸੁਰੱਖਿਅਤ ਤੇ ਵਰਤੋਂ ਵਿੱਚ ਸੁਖਾਲਾ VPN ਹੈ। Firefox ਬਣਾਉਣ ਵਾਲਿਆਂ ਵੱਲੋਂ ਬਣਾਇਆ।</summary>
│ │ │ │    <name xml:lang="cs">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="cs">Rychlá, bezpečná a snadno použitelná VPN. Od tvůrců Firefoxu.</summary>
│ │ │ │    <name xml:lang="cy">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="cy">VPN cyflym, diogel a hawdd ei ddefnyddio. Adeiladwyd gan wneuthurwyr Firefox.</summary>
│ │ │ │ -  <name xml:lang="es-CL">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="es-CL">Un VPN rápido, seguro y fácil de usar. Desarrollado por los creadores de Firefox.</summary>
│ │ │ │ +  <name xml:lang="nb-NO">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="nb-NO">En rask, sikker og brukervennlig VPN. Bygget av skaperne av Firefox.</summary>
│ │ │ │    <name xml:lang="ia">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="ia">Producite per le autores de Firefox. Producite per le productores de Firefox.</summary>
│ │ │ │    <name xml:lang="nl">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="nl">Een snelle, veilige en eenvoudig te gebruiken VPN. Gebouwd door de makers van Firefox.</summary>
│ │ │ │ +  <name xml:lang="pt-PT">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="pt-PT">Uma VPN rápida, segura e fácil de usar. Criada pelos autores do Firefox.</summary>
│ │ │ │ +  <name xml:lang="pt-BR">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="pt-BR">Uma VPN rápida, segura e fácil de usar. Feita pelos criadores do Firefox.</summary>
│ │ │ │    <name xml:lang="fr">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="fr">Un VPN rapide, sûr et facile à utiliser. Conçu par les équipes de Firefox.</summary>
│ │ │ │ -  <name xml:lang="pa-IN">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="pa-IN">ਤੇਜ਼, ਸੁਰੱਖਿਅਤ ਤੇ ਵਰਤੋਂ ਵਿੱਚ ਸੁਖਾਲਾ VPN ਹੈ। Firefox ਬਣਾਉਣ ਵਾਲਿਆਂ ਵੱਲੋਂ ਬਣਾਇਆ।</summary>
│ │ │ │ +  <name xml:lang="hsb">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="hsb">Spěšny, wěsty a lochko wužiwajomny VPN. Wot wuwiwarjow Firefox wuwity.</summary>
│ │ │ │ +  <name xml:lang="es-CL">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="es-CL">Un VPN rápido, seguro y fácil de usar. Desarrollado por los creadores de Firefox.</summary>
│ │ │ │    <name xml:lang="en">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="en">A fast, secure and easy to use VPN. Built by the makers of Firefox.</summary>
│ │ │ │ -  <name xml:lang="nb-NO">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="nb-NO">En rask, sikker og brukervennlig VPN. Bygget av skaperne av Firefox.</summary>
│ │ │ │ -  <name xml:lang="bg">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="bg">Бърз, сигурен и лесен за използване VPN. Създаден от разработчиците на Firefox.</summary>
│ │ │ │ -  <name xml:lang="scn">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="scn">Na manera lesta, sicura e fàcili di usari na VPN. Fatta dî criaturi di Firefox.</summary>
│ │ │ │ -  <name xml:lang="es-MX">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="es-MX">Una VPN rápida, segura y fácil de usar. Creada por los autores de Firefox.</summary>
│ │ │ │ -  <name xml:lang="en-GB">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="en-GB">A fast, secure and easy to use VPN. Built by the makers of Firefox.</summary>
│ │ │ │ -  <name xml:lang="hu">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="hu">Gyors, biztonságos és könnyen használható VPN. A Firefox készítői által összeállítva.</summary>
│ │ │ │ -  <name xml:lang="pl">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="pl">Szybki, bezpieczny i łatwy w użyciu VPN. Zbudowany przez twórców Firefoksa.</summary>
│ │ │ │ -  <name xml:lang="sr">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="sr">Брз, безбедан и лак за употребу ВПН. Направили су га творци Firefox-а.</summary>
│ │ │ │ -  <name xml:lang="sl">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="sl">Hiter, varen in enostaven VPN. Izdelek izdelovalcev Firefoxa.</summary>
│ │ │ │ -  <name xml:lang="kk">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="kk">A fast, secure and easy to use VPN. Built by the makers of Firefox.</summary>
│ │ │ │ -  <name xml:lang="zh-CN">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="zh-CN">高速、安全且易用的 VPN，Firefox 开发商荣誉出品。</summary>
│ │ │ │ -  <name xml:lang="dsb">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="dsb">Malsny, wěsty a lažko wužywajobny VPN. Wót wuwijarjow Firefox wuwity.</summary>
│ │ │ │ -  <name xml:lang="ro">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="ro">Un mod rapid, sigur și ușor de folosire a VPN-ului. Realizat de creatorii Firefox.</summary>
│ │ │ │ -  <name xml:lang="it">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="it">Una VPN veloce, sicura e facile da utilizzare. Realizzata dagli autori di Firefox.</summary>
│ │ │ │ -  <name xml:lang="da">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="da">Hurtig, sikker og brugervenlig VPN. Bygget af holdet bag Firefox.</summary>
│ │ │ │ -  <name xml:lang="nn-NO">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="nn-NO">Ein rask, sikker og brukarvennleg VPN. Bygd av skaparane av Firefox.</summary>
│ │ │ │ -  <name xml:lang="is">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="is">VPN-einkanetshugbúnaður sem vinnur hratt, öruggt og er auðveldur í notkun. Hannað af framleiðendum Firefox.</summary>
│ │ │ │ -  <name xml:lang="fy-NL">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="fy-NL">In rappe, feilige en maklik te brûken VPN. Boud troch de makkers fan Firefox.</summary>
│ │ │ │ -  <name xml:lang="es-AR">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="es-AR">Una VPN rápida, segura y fácil de usar. Hecha por los creadores de Firefox.</summary>
│ │ │ │ -  <name xml:lang="zh-TW">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="zh-TW">這是一套由 Firefox 的開發者打造，又快又安全，還方便使用的 VPN 軟體。</summary>
│ │ │ │ -  <name xml:lang="sk">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="sk">Rýchla, bezpečná a ľahko použiteľná VPN. Od tvorcov Firefoxu.</summary>
│ │ │ │ -  <name xml:lang="oc">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="oc">A fast, secure and easy to use VPN. Built by the makers of Firefox.</summary>
│ │ │ │ -  <name xml:lang="tr">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="tr">Hızlı, güvenli ve kullanımı kolay bir VPN. Firefox’un yapımcılarından.</summary>
│ │ │ │ -  <name xml:lang="th">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="th">VPN ที่รวดเร็ว ปลอดภัย และใช้งานง่าย สร้างขึ้นโดยผู้สร้าง Firefox</summary>
│ │ │ │ -  <name xml:lang="es-ES">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="es-ES">Una VPN rápida, segura y fácil de usar. Creada por los autores de Firefox.</summary>
│ │ │ │    <name xml:lang="sq">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="sq">Një VPN i shpejtë, i sigurt dhe i lehtë për t’u përdorur. Ndërtuar nga krijuesit e Firefox-it.</summary>
│ │ │ │ +  <name xml:lang="sv-SE">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="sv-SE">Ett snabbt, säkert och lättanvänt VPN. Byggt av skaparna av Firefox.</summary>
│ │ │ │ +  <name xml:lang="th">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="th">VPN ที่รวดเร็ว ปลอดภัย และใช้งานง่าย สร้างขึ้นโดยผู้สร้าง Firefox</summary>
│ │ │ │ +  <name xml:lang="fur">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="fur">Une VPN svelte, sigure e facile di doprâ. Fate dai autôrs di Firefox.</summary>
│ │ │ │    <name xml:lang="lo">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="lo">VPN ໄວ, ປອດໄພ ແລະ ໃຊ້ງ່າຍ. ສ້າງຂຶ້ນໂດຍຜູ້ຜະລິດ Firefox.</summary>
│ │ │ │    <name xml:lang="el">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="el">Ένα γρήγορο, ασφαλές και εύχρηστο VPN. Από τους δημιουργούς του Firefox.</summary>
│ │ │ │ +  <name xml:lang="en-CA">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="en-CA">A fast, secure and easy to use VPN. Built by the makers of Firefox.</summary>
│ │ │ │    <name xml:lang="uk">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="uk">Швидка, безпечна та проста у користуванні VPN. Створений виробниками Firefox.</summary>
│ │ │ │ -  <name xml:lang="vi">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="vi">Một VPN nhanh, an toàn và dễ sử dụng. Được xây dựng bởi các nhà sản xuất Firefox.</summary>
│ │ │ │    <name xml:lang="ja">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="ja">高速、安全で使いやすい VPN。 Firefox のメーカーにより構築されました。</summary>
│ │ │ │    <name xml:lang="de">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="de">Ein schnelles, sicheres und benutzerfreundliches VPN – entwickelt von den Machern von Firefox.</summary>
│ │ │ │ +  <name xml:lang="vi">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="vi">Một VPN nhanh, an toàn và dễ sử dụng. Được xây dựng bởi các nhà sản xuất Firefox.</summary>
│ │ │ │ +  <name xml:lang="es-ES">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="es-ES">Una VPN rápida, segura y fácil de usar. Creada por los autores de Firefox.</summary>
│ │ │ │    <name xml:lang="co">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="co">Una reta privata virtuale (VPN) rapida, assicurizata è faciule à impiegà. Cuncepita da l’autori di Firefox.</summary>
│ │ │ │ -  <name xml:lang="sv-SE">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="sv-SE">Ett snabbt, säkert och lättanvänt VPN. Byggt av skaparna av Firefox.</summary>
│ │ │ │    <name xml:lang="id">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="id">VPN yang cepat, aman, dan mudah digunakan. Dibuat oleh pembuat Firefox.</summary>
│ │ │ │ -  <name xml:lang="en-CA">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="en-CA">A fast, secure and easy to use VPN. Built by the makers of Firefox.</summary>
│ │ │ │    <name xml:lang="ru">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="ru">Быстрый, безопасный и простой в использовании VPN. Создан разработчиками Firefox.</summary>
│ │ │ │    <name xml:lang="ko">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="ko">빠르고 안전하며 사용하기 쉬운 VPN입니다. Firefox를 만든 사람들이 만들었습니다.</summary>
│ │ │ │ -  <name xml:lang="fur">Mozilla VPN</name>
│ │ │ │ -  <summary xml:lang="fur">Une VPN svelte, sigure e facile di doprâ. Fate dai autôrs di Firefox.</summary>
│ │ │ │    <name xml:lang="fi">Mozilla VPN</name>
│ │ │ │    <summary xml:lang="fi">Nopea, turvallinen ja helppokäyttöinen VPN. Firefoxin tekijöiden rakentama.</summary>
│ │ │ │ +  <name xml:lang="sl">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="sl">Hiter, varen in enostaven VPN. Izdelek izdelovalcev Firefoxa.</summary>
│ │ │ │ +  <name xml:lang="nn-NO">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="nn-NO">Ein rask, sikker og brukarvennleg VPN. Bygd av skaparane av Firefox.</summary>
│ │ │ │ +  <name xml:lang="sr">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="sr">Брз, безбедан и лак за употребу ВПН. Направили су га творци Firefox-а.</summary>
│ │ │ │ +  <name xml:lang="fy-NL">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="fy-NL">In rappe, feilige en maklik te brûken VPN. Boud troch de makkers fan Firefox.</summary>
│ │ │ │ +  <name xml:lang="kk">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="kk">A fast, secure and easy to use VPN. Built by the makers of Firefox.</summary>
│ │ │ │ +  <name xml:lang="es-AR">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="es-AR">Una VPN rápida, segura y fácil de usar. Hecha por los creadores de Firefox.</summary>
│ │ │ │ +  <name xml:lang="it">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="it">Una VPN veloce, sicura e facile da utilizzare. Realizzata dagli autori di Firefox.</summary>
│ │ │ │ +  <name xml:lang="ro">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="ro">Un mod rapid, sigur și ușor de folosire a VPN-ului. Realizat de creatorii Firefox.</summary>
│ │ │ │ +  <name xml:lang="zh-TW">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="zh-TW">這是一套由 Firefox 的開發者打造，又快又安全，還方便使用的 VPN 軟體。</summary>
│ │ │ │ +  <name xml:lang="da">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="da">Hurtig, sikker og brugervenlig VPN. Bygget af holdet bag Firefox.</summary>
│ │ │ │ +  <name xml:lang="is">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="is">VPN-einkanetshugbúnaður sem vinnur hratt, öruggt og er auðveldur í notkun. Hannað af framleiðendum Firefox.</summary>
│ │ │ │ +  <name xml:lang="dsb">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="dsb">Malsny, wěsty a lažko wužywajobny VPN. Wót wuwijarjow Firefox wuwity.</summary>
│ │ │ │ +  <name xml:lang="zh-CN">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="zh-CN">高速、安全且易用的 VPN，Firefox 开发商荣誉出品。</summary>
│ │ │ │ +  <name xml:lang="oc">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="oc">A fast, secure and easy to use VPN. Built by the makers of Firefox.</summary>
│ │ │ │ +  <name xml:lang="tr">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="tr">Hızlı, güvenli ve kullanımı kolay bir VPN. Firefox’un yapımcılarından.</summary>
│ │ │ │ +  <name xml:lang="sk">Mozilla VPN</name>
│ │ │ │ +  <summary xml:lang="sk">Rýchla, bezpečná a ľahko použiteľná VPN. Od tvorcov Firefoxu.</summary>
│ │ │ │    <metadata_license>CC0-1.0</metadata_license>
│ │ │ │    <project_license>MPL-2.0</project_license>
│ │ │ │    <content_rating type="oars-1.1"/>
│ │ │ │    <developer id="org.mozilla">
│ │ │ │      <name>Mozilla Corporation</name>
│ │ │ │    </developer>
│ │ │ │    <icon type="remote">https://raw.githubusercontent.com/mozilla-mobile/mozilla-vpn-client/refs/heads/main/src/ui/resources/logo-generic.svg</icon>
```
### Notify maintainers

@andersk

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
GitHub: https://github.com/NixOS/nixpkgs/issues/607629
