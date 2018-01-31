From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Update LLVM default 4 -> 5
Date: Wed, 31 Jan 2018 23:07:32 +0000
Message-ID: <33374.c362101621@nixpkgs.nixlore.dev>
In-Reply-To: <33374@nixpkgs.nixlore.dev>
References: <33374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33374#issuecomment-362101621
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The python output resolves that issue, next is `darwin.ICU` that doesn't build.

```
1 warning generated.
   c++	 ...  japancal.cpp
   c++	 ...  gregoimp.cpp
   c++	 ...  hebrwcal.cpp
   c++	 ...  indiancal.cpp
   c++	 ...  chnsecal.cpp
   c++	 ...  cecal.cpp
   c++	 ...  coptccal.cpp
   c++	 ...  nfsubs.cpp
   c++	 ...  dangical.cpp
   c++	 ...  ethpccal.cpp
   c++	 ...  coleitr.cpp
   c++	 ...  coll.cpp
   c++	 ...  sortkey.cpp
   c++	 ...  bocsu.cpp
   c++	 ...  ucoleitr.cpp
   c++	 ...  ucol.cpp
ucoleitr.cpp:323:28: error: qualified reference to 'UCollationPCE' is a constructor name rather than a type in this context
    return (UCollationPCE::UCollationPCE(elems)).nextProcessed(ixLow, ixHigh, status);
                           ^
ucoleitr.cpp:387:28: error: qualified reference to 'UCollationPCE' is a constructor name rather than a type in this context
    return (UCollationPCE::UCollationPCE(elems)).previousProcessed(ixLow, ixHigh, status);
                           ^
2 errors generated.
*** Failed compilation command follows: ----------------------------------------------------------
c++ -DU_ATTRIBUTE_DEPRECATED= -DU_I18N_IMPLEMENTATION -DSTD_INSPIRED -DMAC_OS_X_VERSION_MIN_REQUIRED=1070 -DU_HAVE_ATOMIC=1 -DU_DISABLE_RENAMING=1 -I. -I../common -DU_SHOW_CPLUSPLUS_API=1 -DU_SHOW_INTERNAL_API=1 -DU_TIMEZONE=timezone -DICU_DATA_DIR="/usr/share/icu/" -g -Os -Wglobal-constructors -fno-exceptions -fvisibility=hidden -fvisibility-inlines-hidden -fno-common -c -dynamic -MMD -MT ucoleitr.d ucoleitr.o ucoleitr.ao -o ucoleitr.o ucoleitr.cpp
```
