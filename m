From: "periklis" <periklis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] [RFC] A large batch of cross-compilation fixes
Date: Mon, 06 Nov 2017 14:25:21 +0000
Message-ID: <30882.c342163553@nixpkgs.nixlore.dev>
In-Reply-To: <30882@nixpkgs.nixlore.dev>
References: <30882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30882#issuecomment-342163553
X-GitHub-Login: periklis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

First of all many many kudos to @bgamari for this batch of insightful work.

@Ericson2314  & @bgamari 
I think this PR hits the surface in terms of cross compilation. These changes make visible what work has already been done and what cc patterns for maintainers emerge. We will need a docs/education/migration step for packages to use the cross-compilation pipeline after #29396 and #26805 get merged beyond just explaining all the derivation inputs variables.

I noticed the following patterns for maintainers, please beat me if i misunderstood:
- Package maintainers have to adapt their `doCheck` to assert `host==build` or blacklist tests not cross-compiling
- Package maintainers have to split their `nativeBuildInputs` and `nativePropagatedBuildInputs` because of the minimum dependency for `buildPackages.stdenv.cc` in the first variable
- Package maintainers of Autoconf-based packages need to be aware of the `autoreconfHook`
- Package maintainers of packages with assembler-generating configure code should be aware of how to manage their build process for cc, e.g. [libgcrypt/mpi](https://git.gnupg.org/cgi-bin/gitweb.cgi?p=libgcrypt.git;a=tree;f=mpi;h=17a9cb267cbfa8e7f2e2ba7f1fe8f1b8f767a78e;hb=HEAD)
- Package maintainers need to be aware when to use `configurePlatforms`, e.g. [guile](https://github.com/NixOS/nixpkgs/pull/30882/commits/3df7db0d564a86d66323afca6e57349d9bbd3e5f)
- Educate maintainers not to hardcode usage of tools from the GNU Toolchain, eg. [ar](https://github.com/NixOS/nixpkgs/pull/30882/commits/f9691266259f9eede29f26416aaed4e6b4a69d6e)

Also the following hacks are not obvious from a maintenance perspective, but work:
- A pattern of manual `configureFlags`/`makeFlags` wiring seems to emerge in some packages, e.g. [gnu-efi: makeFlags](https://github.com/NixOS/nixpkgs/pull/30882/commits/6695d929b53656265a45ac605cc41fe084f2a5a7) and [lzip: configureFlags](https://github.com/NixOS/nixpkgs/pull/30882/commits/d7257980fd89c6b058915920c2a7c920aed76ae6), which seems a brittle approach by not using our wrapper?!?
- Manual `-rpath-link` usage, e.g. [libssh2](https://github.com/NixOS/nixpkgs/pull/308882/commits/36b176f1ac9dbc78bde7c0fe7966f7adab9b20a1) or [curl](https://github.com/NixOS/nixpkgs/pull/30882/commits/b4adea3f063014d9525ac5329a37d47ffaad1961)

Finally, the following list of packages mentioned in this PR-changeset, should be picked in a separate PR in order to provide a minimum proper cross-compiling base set for package maintainers, in case this PR takes to long to hit master/staging:
- [LLVM](https://github.com/NixOS/nixpkgs/pull/30882/commits/f84c221667ce2eb896835dbfe567fe3f7b3c8750)
- [pkgconfig](https://github.com/NixOS/nixpkgs/pull/30882/commits/cd2c78afa7028050c3c573ceccc52e8375d65b92)
- [fetchurl](https://github.com/NixOS/nixpkgs/pull/30882/commits/e3c5b44552b5b70e46eead3986d311cccafc3d24)
- [curl](https://github.com/NixOS/nixpkgs/pull/30882/commits/1cb009eca498b48d08e84c38dac99a6d6603ec9f)
- [check-meta](https://github.com/NixOS/nixpkgs/pull/30882/commits/734601e8771890ba6ad369a233a241416004d0ca)
- [kernel](https://github.com/NixOS/nixpkgs/pull/30882/commits/a663d30039389dce28a8b4d69b49c37521b7bdd2) and [kernel kmod](https://github.com/NixOS/nixpkgs/pull/30882/commits/777d394b53d785098ef45995dabdbac565385f81)
- [boost](https://github.com/NixOS/nixpkgs/pull/30882/commits/9be991061f41ea808013a0114a09b0eacdbfc384) maybe?
- [gcc](https://github.com/NixOS/nixpkgs/pull/30882/commits/acfd4fc6a98041ff98babfa036fe98e6f4bdff48),  [gcc configureFlags](https://github.com/NixOS/nixpkgs/pull/30882/commits/5146063f7052a4a260b5272ea2ca3c6c3b458946), [gcc crossAttrs](https://github.com/NixOS/nixpkgs/pull/30882/commits/ee2de10d08ef47bdf4bbd28cfdba4b2d34fc4abc)

P.S. Yes i went through each commit :)
