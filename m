From: "Anton-Latukha" <Anton-Latukha@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] djvulibre: add {lib, man} outputs
Date: Mon, 29 Jun 2020 15:39:57 +0000
Message-ID: <70040.c651200508@nixpkgs.nixlore.dev>
In-Reply-To: <70040@nixpkgs.nixlore.dev>
References: <70040@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70040#issuecomment-651200508
X-GitHub-Login: Anton-Latukha
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, this was so long ago, that I did forget which is in `out`.

Indeed the 2 of three `{out, bin, lib}` argument has a solid ground for almost all cases from a minimalist point of view. The majority of times it would indeed be true. But it is also true that for simplicity all types of outputs seem logical to just include in most cases, to let the CI lay everything in the proper places and reduce closures.

If this would not get accepted at the gates, I would review and, well, rebase it once more, but, well, I'd prefer to live poor Hydra crunching what it needs upstream, and leave-out massive rebuild this time, since massive rebuild already resolved in success.
