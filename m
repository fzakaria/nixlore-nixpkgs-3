From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Fully static Haskell executables - overview issue
Date: Sun, 06 Nov 2022 12:15:16 +0000
Message-ID: <43795.c1304787866@nixpkgs.nixlore.dev>
In-Reply-To: <43795@nixpkgs.nixlore.dev>
References: <43795@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/43795#issuecomment-1304787866
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Statically linked Haskell executables are smaller than the sum of their parts – or rather dependencies. My guess would be that it is to a degree where it would take a lot of installed packages for the deduplication effect outweighing the save, but that would require some testing.

Other factors are that the store paths of libraries tend to be quite big:

* We ship the same library basically three times: Shared object, static archive, profiling archive. The reason why we don't optimize for space efficiency here because we know end user software won't reference this usually. The profiling builds do save Haskell developers looking to use nixpkgs a lot of build time though.
* GHC can't be separated from the core libraries properly, so dynamically linking any Haskell packages would incur a baseline cost of referencing GHC which is ~1GB.
* Libraries can't be properly separated from their documentation due to some absolute references. So linking against a library also requires downloading its documentation unconditionally.

These factors mean that dynamic linking is atrocious and only really feasible in cases where you need all the dependencies and GHC anyways (e.g. HLS). There is still some optimization potential in splitting the derivations up more, into smaller derivations (for GHC if the build system allows it eventually) and into smaller outputs for ordinary packages that *don't* reference each other which is the trouble so far.
