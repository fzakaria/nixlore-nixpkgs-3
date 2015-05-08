From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell-wreq: fix on GHC 7.10.1
Date: Fri, 08 May 2015 20:19:50 +0000
Message-ID: <7766.c100351190@nixpkgs.nixlore.dev>
In-Reply-To: <7766@nixpkgs.nixlore.dev>
References: <7766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7766#issuecomment-100351190
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To be honest, I am fairly reluctant to cherry pick these kind of patches. When we make those kind of changes, we deviate from Hackage and start living in a parallel universe in which there exists a package called `wreq-0.3.0.1` that can be compiled with GHC 7.10.x all the while the rest of the world believes that this isn't possible. IMHO, it's possible to patch upstream software in the interest of the greater good (i.e. because the build fix enables many other packages to compile that otherwise wouldn't), but `wreq` doesn't seem like a package that's vital for Nixpkgs as a whole.

My favorite solution would be to lobby the upstream maintainers for a new release. Meanwhile, our override system allows anyone who wants `wreq` fixed, like, _RIGHT NOW_, to replace the package with a variant that's built directly from the upstream git repository.

Would that approach work for you? Or is there some other compelling reason to patch `wreq` in Nixpkgs that I missed?
