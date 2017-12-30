From: "bgamari" <bgamari@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/21] Make cross compilation elegant
Date: Sat, 30 Dec 2017 04:59:45 +0000
Message-ID: <26805.r86024013@nixpkgs.nixlore.dev>
In-Reply-To: <26805@nixpkgs.nixlore.dev>
References: <26805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26805#pullrequestreview-86024013
X-GitHub-Login: bgamari
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Great work, @Ericson2314! Your `bash`-fu is truly legendary.

The discussion in the manual is quite thorough, although could use a bit of refinement. I've pointed out a few of the sharp edges in-line. Moreover, I think it is really missing a "cook-book" style discussion explaining common problems that package contributors will experience when getting there packages to cross-compile and how they can be solved. A few things to include might be,

* What if my package's build system needs to build a  program to be run under the build environment? Answer: `depsBuildBuild = [ buildPackages.stdenv.cc ];`
* "My package fails to find `ar`" Answer: Point out that many packages assume that an unprefixed `ar` is available but Nix doesn't provide one. It may be necessary to patch the package to fix the build system to use a prefixed `ar`.
* "My package's testsuite needs to run host code" Response: `doCheck = stdenv.hostPlatform != stdenv.buildPlatfrom;`

Of course, it would be quite reasonable to leave this for a later PR.

A general comment: one of the thing that working on GHC has taught me is the value having easily-followed references from implementation to summarizing documentation. In GHC this documentation takes the form of "Notes" which can be "linked to" with a well recognized syntax.

I think having this ability in nixpkgs would be quite useful, especially for the more subtle bits like this.
