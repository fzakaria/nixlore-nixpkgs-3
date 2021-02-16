From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: R arrow package
Date: Tue, 16 Feb 2021 11:56:42 +0000
Message-ID: <81761.c779789803@nixpkgs.nixlore.dev>
In-Reply-To: <81761@nixpkgs.nixlore.dev>
References: <81761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/81761#issuecomment-779789803
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`rPackages.arrow` should work fine in `master` starting after 64b5504939f37e608b3e894287abf9890a6fcc79 and c4d8bd324f2733d8706e932052bb3f2e50d64ed4.

To answer @TikhonJelvis's questions:

> What's the best way to proceed? Should I do another CRAN/etc version bump? Is there some lighter-weight way to only upgrade the R Arrow package?

I have updated only the `arrow` package now because I didn't have much time and I just wanted to get results as quickly as possible, but updating the package set in its entirety would be the better solution here, even if it is more effort. Our package set is pretty old already. Anyhow, it *is* possible to cherry-pick certain updates for R if a complete update is undesirable for some reason.

> Is there a way to point the R package at an older version of the Arrow C++ library?

If we would have an older version around, then it would be possible to point the R build to it by adding an appropriate override: https://github.com/NixOS/nixpkgs/blob/c4d8bd324f2733d8706e932052bb3f2e50d64ed4/pkgs/development/r-modules/default.nix#L234

> Going forwards, if the C++ library has breaking releases relatively often, would we need to bump the entire R package set often to keep them in sync? 

That would be the best solution, IMHO. Updating `arrow` comes with the risk that dependencies or `arrow` become outdated and we end up losing features or performance or maybe even introducing bugs. It's not a major risk, I suppose, but still updating the package set would be preferable. The maintenance effort involved in such an update is moderate, IMHO.
