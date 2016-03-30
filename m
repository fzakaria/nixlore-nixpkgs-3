From: "reltuk" <reltuk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: Require libstdc++.so.6
Date: Wed, 30 Mar 2016 17:08:54 +0000
Message-ID: <11915.c203531784@nixpkgs.nixlore.dev>
In-Reply-To: <11915@nixpkgs.nixlore.dev>
References: <11915@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11915#issuecomment-203531784
X-GitHub-Login: reltuk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into this problem. The offending .so is coming bundled in the gradle distribution, and we can `patchelf` it. The following is one approach:

https://gist.github.com/reltuk/8680b5aa428a31db1cb4874a129bf4b6

If a user already has the library extracted in their `~/.gradle` directory, they'll need to delete it. Running the patched gradle will then extract the patched .so and things work as expected.

@NeQuissimus Regarding how to handle JAR dependencies in nixpkgs and building Java packages from source --- I'm very interested in approaches there. Things like https://github.com/NixOS/nixpkgs/blob/master/pkgs/applications/networking/cluster/chronos/fetch-chronos-deps.sh just download the transitive closure of artifacts into a single fixed output derivation. But that hurts parallelism and sharing. I think another approach would be to make every file a `fetchurl` derivation and make another repo derivation which is a symlink farm of the dependencies needed to build the thing. Is that similar to what you had in mind?

One question would be what's worth building from source versus pulling from maven. Any reasonably sized closure is going to have a lot of diversity in how depended-on libraries are built, and manually specifying all dependencies will get tedious and hard to maintain fast. Solutions for other languages in nixpkgs (haskell, elm, erlang, etc.) seem to rely on generating nix expressions for the builds, but the build systems are somewhat more standard across the package repository they're pulling from than maven central is. Maven central is really a binary cache with dependency information, and no real guarantees about source location, build system, etc.
