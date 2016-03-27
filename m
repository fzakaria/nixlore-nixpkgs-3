From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Sun, 27 Mar 2016 22:46:00 +0000
Message-ID: <10851.c202164445@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202164445
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ericson2314 

> When building a secure fix-point, check if it's vanilla versions is built

Note if you are always expecting to recompile from scratch, then there is no point of making security updates this way.  But, one of the force of the Nix package manager is the fact that you can download pre-compiled binary packages by computing the hashes of the `outPath`.  Thus, as the vanilla version is supposed to already be in the binary cache.  A large number of the packages from the vanilla version are effectively built by the buildfarm.
