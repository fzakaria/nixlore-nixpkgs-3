From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/72] R,rPackages: R 4.6.1 -> 4.6.2 and bump CRAN/BioC
Date: Tue, 08 Dec 2026 01:07:11 +0000
Message-ID: <598093.c7501478741@nixpkgs.nixlore.dev>
In-Reply-To: <598093@nixpkgs.nixlore.dev>
References: <598093@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/598093#issuecomment-7501478741
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261208010711.35RtgDRo3Yx_c3wdcZvJRnt3Hh10bcA05P_1dD1anv4@z>

## `nixpkgs-review` result

Generated using [`nixpkgs-review`](https://github.com/Mic92/nixpkgs-review).

Command: `nixpkgs-review pr 598093`
Commit: `aacfaf30a07e458e769040f25e62594c19cad9e2`

---
### `x86_64-linux`

  ⏩ 3 packages blacklisted:

- tests.writers.bin.rscript
- tests.writers.simple.rscript
- tests.pkg-config.defaultPkgConfigPackages.tests-combined

  ❌ 1 package failed to build:

- yap

  ✅ 47 packages built:

- jags
- R
- ark
- breseq
- git-unroll
- arf
- postgresql15Packages.plr
- postgresql17Packages.plr
- postgresql16Packages.plr
- postgresql19Packages.plr
- ocamlPackages.ocaml-r (ocamlPackages_latest.ocaml-r)
- postgresqlPackages.plr (postgresql18Packages.plr)
- dataspell
- golden-cheetah-bin
- macaulay2
- python313Packages.rpy2-rinterface
- python313Packages.rchitect
- python313Packages.rpy2-robjects
- python313Packages.rpy2
- python314Packages.rchitect
- python314Packages.rpy2-rinterface
- python314Packages.rpy2-robjects
- python314Packages.rpy2
- radian
- resorter
- quarto
- python314Packages.otter-grader
- jupyter-all
- jasp-desktop
- diffoscope
- rstudio-server
- rstudioServerWrapper
- spark (spark4, spark_4_0)
- spark_3_4
- spark3 (spark_3_5)
- spip
- tests.pkg-config.defaultPkgConfigPackages.libR
- rstudio
- rstudioWrapper
- vscode-extensions.reditorsupport.r
- sage
- sageWithDoc
- vimPlugins.macaulay2
- python313Packages.cnvkit
- python314Packages.cnvkit
- python313Packages.otter-grader
- pyspread

---

yap
<pre>                 from /build/source/H/Yap.h:358,
                 from /build/source/os/sysbits.h:25,
                 from /build/source/os/sysbits.c:33:
/build/source/H/TermExt.h: In function &#x27;__MkStringTerm&#x27;:
/build/source/H/TermExt.h:261:52: error: expected expression before &#x27;;&#x27; token
  261 |     size_t request = (sz + CELLSIZE - 1) / CELLSIZE; // request is in cells &gt;= 1
      |                                                    ^
make[2]: *** [os/CMakeFiles/libYAPOs.dir/build.make:152: os/CMakeFiles/libYAPOs.dir/console.c.o] Error 1
make[2]: *** [os/CMakeFiles/libYAPOs.dir/build.make:320: os/CMakeFiles/libYAPOs.dir/streams.c.o] Error 1
make[2]: *** [os/CMakeFiles/libYAPOs.dir/build.make:208: os/CMakeFiles/libYAPOs.dir/iopreds.c.o] Error 1
In file included from /build/source/H/YapText.h:143,
                 from /build/source/H/Yap.h:833:
/build/source/include/YapUTF8.h: At top level:
/build/source/include/YapUTF8.h:27:20: error: operator &#x27;==&#x27; has no left operand
   27 | #if SIZEOF_WCHAR_T == 2
      |                    ^~
make[2]: *** [os/CMakeFiles/libYAPOs.dir/build.make:334: os/CMakeFiles/libYAPOs.dir/sysbits.c.o] Error 1
make[1]: *** [CMakeFiles/Makefile2:1056: os/CMakeFiles/libYAPOs.dir/all] Error 2
[ 22%] Built target utf8proc
make: *** [Makefile:159: all] Error 2</pre>
