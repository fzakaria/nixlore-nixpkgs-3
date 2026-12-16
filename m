From: "trivialfis" <trivialfis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xgboost: 3.0.5 -> 3.4.2
Date: Wed, 16 Dec 2026 04:08:57 +0000
Message-ID: <589675.c7758872130@nixpkgs.nixlore.dev>
In-Reply-To: <589675@nixpkgs.nixlore.dev>
References: <589675@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589675#issuecomment-7758872130
X-GitHub-Login: trivialfis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I help maintain the xgboost project, please let me know if you run into issues relevant to the upstream.

> The failing Haskell package doesn't build on master either. Last commit to xgboost-haskell was in 2017. Maybe it should be marked broken or removed from nixpkgs.

If so, I think nix could remove the package. Based on the error message, the Haskell wrapper tried to load deprecated and removed C symbols. It's unlikely to keep that package up to date.
