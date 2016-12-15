From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Add binary snapshots of GHC versions newer than 7.4.x for quicker bootstrapping
Date: Thu, 15 Dec 2016 01:37:32 +0000
Message-ID: <19926.c267211644@nixpkgs.nixlore.dev>
In-Reply-To: <19926@nixpkgs.nixlore.dev>
References: <19926@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19926#issuecomment-267211644
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To answer @vcunat's question, it looks like roughly you can build using ~4 minor versions earlier although it seems to change.  The release notes for each describe the requirements, apparently.

For example, it seems 7.10.3 can be built with 7.6 or newer:

https://www.haskell.org/ghc/download_ghc_7_10_3#sources

Looks like we can skip a stage by either
* Creating 7.6.3 binary package and using it to build everything after it and before 8.0.1.  Luckily everything after it (7.8 onwards) can be built with `enableParallelBuilding` which helps quite a bit.  This shortens the build chain for more versions but requires putting together a 7.6.3 bindist.
* If building 7.10 quickly is less of an issue now that 8.0.1 is out (I couldn't say), we could instead simply change 8.0.x+ to build using 7.8.4 (skipping the need to build 7.10.3).  According to https://www.haskell.org/ghc/download_ghc_8_0_1#sources 7.8 is all that's needed.

For my needs, the second option sounds better and I'm testing that currently to see if anything obviously breaks...

Thoughts?
