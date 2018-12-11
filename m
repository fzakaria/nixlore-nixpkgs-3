From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libcouchbase: error build
Date: Tue, 11 Dec 2018 08:42:34 +0000
Message-ID: <51837.c446118040@nixpkgs.nixlore.dev>
In-Reply-To: <51837@nixpkgs.nixlore.dev>
References: <51837@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51837#issuecomment-446118040
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did a bisect, first bad commit: 70e2b0bef065b1b9e68f8a86f8fc619ed3c6613e

 bisect log </summbary
```
git bisect start
# good: [61c3169a0e17d789c566d5b241bfe309ce4a6275] Merge pull request #51713 from dtzWill/update/xpad-5.2.0
git bisect good 61c3169a0e17d789c566d5b241bfe309ce4a6275
# bad: [9a7ce7d69a82fd29fbe92b2208a2645e19e4b80a] Merge pull request #51728 from ck3d/fix-lirc-runtime-owner-ship
git bisect bad 9a7ce7d69a82fd29fbe92b2208a2645e19e4b80a
# bad: [9a7ce7d69a82fd29fbe92b2208a2645e19e4b80a] Merge pull request #51728 from ck3d/fix-lirc-runtime-owner-ship
git bisect bad 9a7ce7d69a82fd29fbe92b2208a2645e19e4b80a
# bad: [dc5afbd775fd4ee584ed82b74df1d4dec5816fcc] gtk3: 3.22.30 → 3.24.1
git bisect bad dc5afbd775fd4ee584ed82b74df1d4dec5816fcc
# bad: [fe6a9a37b99a89288db055ddda1916ec83ec0d31] brave: version is just 0.56.15
git bisect bad fe6a9a37b99a89288db055ddda1916ec83ec0d31
# bad: [e8bce19aeaecbae12da05049944fc4776035c15b] openssl: fix cross compile (perl)
git bisect bad e8bce19aeaecbae12da05049944fc4776035c15b
# bad: [36e2e9dd3383c42c60f20e026a51d127d7e299dc] fontconfig: use native xsltproc in case of cross compilation
git bisect bad 36e2e9dd3383c42c60f20e026a51d127d7e299dc
# bad: [70e2b0bef065b1b9e68f8a86f8fc619ed3c6613e] cmake: also set CTEST_PARALLEL_LEVEL
git bisect bad 70e2b0bef065b1b9e68f8a86f8fc619ed3c6613e
# good: [2c47a4229f3b3c22b4d7d337694dcf2067b41594] treewide: remove ctest usages
git bisect good 2c47a4229f3b3c22b4d7d337694dcf2067b41594
# good: [a16c04c9d3669c2f5baab8ac28f7e06bf8a7759e] ninja: don’t use build/install/check flags in setup-hook
git bisect good a16c04c9d3669c2f5baab8ac28f7e06bf8a7759e
# good: [285eb9a8949a63446fd8bdffbe30a8468ed897c7] cmake: set CTEST_OUTPUT_ON_FAILURE globally
git bisect good 285eb9a8949a63446fd8bdffbe30a8468ed897c7
# first bad commit: [70e2b0bef065b1b9e68f8a86f8fc619ed3c6613e] cmake: also set CTEST_PARALLEL_LEVEL
```
Setting `enableParallelChecking = false;` fixes the build :)
