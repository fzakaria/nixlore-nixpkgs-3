From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Wed, 20 Dec 2017 14:24:10 +0000
Message-ID: <31965.c353076045@nixpkgs.nixlore.dev>
In-Reply-To: <31965@nixpkgs.nixlore.dev>
References: <31965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31965#issuecomment-353076045
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My hypothesis (observed on my hydra) is that aarch64 is flooded by haskell builds that do not respect NIX_BUILD_CORES anyway, and the only temporary solution is to decrease build-max-jobs: https://github.com/NixOS/nixpkgs/pull/32697#issuecomment-352025357 . I think that a reasonably good solution is to increase `ulimit -u` far above the practical limit and introduce cgroup classifier: https://github.com/NixOS/nixpkgs/pull/32271#issuecomment-352664610
