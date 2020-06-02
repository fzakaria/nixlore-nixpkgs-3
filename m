From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] add maintainer scripts for haskell package generation
Date: Tue, 02 Jun 2020 07:27:18 +0000
Message-ID: <86699.c637346658@nixpkgs.nixlore.dev>
In-Reply-To: <86699@nixpkgs.nixlore.dev>
References: <86699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86699#issuecomment-637346658
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> There is one reason, why we maybe want more reproducibility than we have right now.

Just to avoid misunderstandings: we **have** reproducibility. `hackage2nix` records the version of itself and of Hackage that was used to generate the `hackage-packages.nix` file. What don't have is a `--re-generate` flag to `update-nixpkgs.sh` that resets the Hackage snapshot to the version that was used to generate the current Nixpkgs checkout, so that users can easily take advantage of that information.
