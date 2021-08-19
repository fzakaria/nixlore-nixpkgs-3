From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add NVIDIA licenses
Date: Thu, 19 Aug 2021 07:10:23 +0000
Message-ID: <76233.c901666787@nixpkgs.nixlore.dev>
In-Reply-To: <76233@nixpkgs.nixlore.dev>
References: <76233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76233#issuecomment-901666787
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think the solution starts with someone adding such filters to Hydra.

This is basically infeasible with Hydra, since the Nix `post-build-hook` on each worker is used to upload to binary cache. Hydra has no way to filter what ends up in binary cache to the best of my knowledge.

script [here](https://github.com/tbenst/nix-data-hydra/blob/d0f58e0588715495c02cbe227edcb38e050b2695/hydra-server.nix#L22) may give some inspiration. Sadly I've had no bandwidth to continue this work on tooling as now a "senior grad student"......
