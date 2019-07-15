From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Many packages from SciPy sprints important to numpy, scipy, numba, matplotlib
Date: Mon, 15 Jul 2019 12:38:23 +0000
Message-ID: <64751.c511384828@nixpkgs.nixlore.dev>
In-Reply-To: <64751@nixpkgs.nixlore.dev>
References: <64751@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64751#issuecomment-511384828
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Initially, I think I would go for a Hydra instance, with a job per project. Each job could evaluate the same expressions, however, in each job one of the expressions would be overridden to point to master. We could eventually also look into combinations (numpy@master and scipy@master). Hydra could monitor the repo's, fetching e.g. every 5 minutes. I think a single quadcore machine would be more than sufficient.

If projects want to use it and make it part of their CI they could use Travis to perform a Nix build. The project would then need a simple Nix expression that injects the package in the package set and builds a list of packages.
