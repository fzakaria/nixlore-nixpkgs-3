From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Sun, 27 Mar 2016 19:06:01 +0000
Message-ID: <10851.c202126149@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202126149
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Mathnerd314 because relying on the nix-store implies that you have to build the packages first.  Thus you nix expression is as deterministic as your build, and the result of your nix expression depends on the result of your builds.

By computing the set of dependencies based on the information contained in the nix expression only, I can predict the `outPath` of all the patched packages ahead of the build.

This is a sane approach, because you do not need to build all the packages to know their hashes, and it is predictable.
