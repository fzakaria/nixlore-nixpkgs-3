From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot build ghc-7.6.3 based packages on OS X
Date: Sat, 03 May 2014 01:09:13 +0000
Message-ID: <2476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2476
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I updated my `nixpkgs` today after a few days of absence, and now when I try to build any Haskell package using GHC 7.6.3 I get:

```
source root is regex-posix-0.95.2
patching sources
configuring
[1 of 1] Compiling Main             ( Setup.hs, Setup.o )
Linking Setup ...
Undefined symbols for architecture x86_64:
  "_Cabalzm1zi16zi0_DistributionziSystem_zdfTextArchzuzdcdisp_info", referenced from:
      _s6wO_info in libHSCabal-1.16.0.a(InstallDirs.o)
  "_base_GHCziShow_showListzu{u_info", referenced from:
      _Cabalzm1zi16zi0_DistributionziSystem_zdfShowArchzuzdcshowList_info in libHSCabal-1.16.0.a(System.o)
      _Cabalzm1zi16zi0_DistributionziSystem_zdfShowOSzuzdcshowList_info in libHSCabal-1.16.0.a(System.o)
      _Cabalzm1zi16zi0_DistributionziSystem_zdfShowPlatformzuzdcshowList_info in libHSCabal-1.16.0.a(System.o)
  "_base_GJCziBase_map_info", referenced from:
      [Cabalzm1zi16zi0_DistributionziSystem_zdfTextArch17_info in libHSCabal-1.16.0.a(System.o)
      _Cabalzm1zi16zi0_DistributionziSystem_zdfTextArch16_info in libHSCabal-1.16.0.a(System.o)
      _Cabalzm1zi16zi0_DistributionziSystem_zdfTextArch15_info in libHSCabal-1.16.0.a(System.o)
      Cabalzm1zi16zi0_DistributionziSystem_zdfTextArch14_info in libHSCabal-1.16.0.a(System.o)
      _Cabalzm1zi16zi0_DistributionziSystem_zdfTextArch13_info in libHSCabal-1.16.0.a(System.o)
      _Cabalzm1zi16zi0_DistributionziSystem_zdfTextArch12_info in libHSCabal-1.16.0.a(System.o)
      _Cabalzm1zi16zi0_fistributionziSystem_zdfTextArch11_info in libHSCabal-1.16.0.a(System.o)
      ...
  "_prettyzm1zi1zi1zi0_TextziPrettyPrintziHughesPJ_uext_info", referenced from:
      _s2Fn_info in libHSCabal-1.16.0.a(System.o)
      _s2H5_info in libHSCabal-1.16.0.a(System.o)
ld: symbol(s) not found for architecture x86_64
collect2: error: ld returned 1 exit status
```

I cannot see anything in the commit log which would lead to this, so I'm posting the issue here in case anyone has ideas.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2476
