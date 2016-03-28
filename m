From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Shipping Security Updates
Date: Mon, 28 Mar 2016 09:56:29 +0000
Message-ID: <10851.c202326334@nixpkgs.nixlore.dev>
In-Reply-To: <10851@nixpkgs.nixlore.dev>
References: <10851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10851#issuecomment-202326334
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note, the source of the dependencies is one tiny part of the algorithm.  Using `callPackage`, `buildInputs`, or pre-computed runtime dependencies (*), is irrelevant to how this patching mechanism works, and we can be debated about it later.

The important point here, is that this patching mechanism does not involve querying anything out-side the Nix language.  Which makes the generation of the compilation rules deterministic, and this determinism is reflected by a stable hash for the `outPath` of the patched packages.

Another important point, is that this approach provides a nice way to handle security updates, as simple as maintaining another branch of Nixpkgs, which we already do for releases.  Thus, this approach would be a tiny burden for package maintainers, while being transparent for all users.

(*) As I mentioned during my talk, we can optimize this mechanism to let hydra help us filter the list of build time dependencies, by using pre-computed runtime dependencies, as part of the security channel that we would distribute.
