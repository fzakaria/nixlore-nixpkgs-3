From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] palemoon: 27.9.4 -> 28.2.1
Date: Sun, 09 Dec 2018 14:39:08 +0000
Message-ID: <51161.c445543224@nixpkgs.nixlore.dev>
In-Reply-To: <51161@nixpkgs.nixlore.dev>
References: <51161@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51161#issuecomment-445543224
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried to build but I've been unable to.

That's probably just unchanged by this PR, but it could be improved if you care about the package.  It eats very much RAM per thread and it doesn't respect `$NIX_BUILD_CORES` &ndash; instead it detects how many threads the machine can run.  Note that this is very unfriendly also for our build farm where we have machines with dozens of threads and yet we'd like to run e.g. a dozen derivation builds at once on such a machine; our default `make -j$NIX_BUILD_CORES -l$NIX_BUILD_CORES` has worked reasonably well.  _Example: I retried with 4-threaded machine with 8 GiB RAM, unsuccessfully, knowing that my 16/16 combination could be considered unbalanced._
