From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Optimize Nix build CPU utilization with NIX_MAX_CORES
Date: Wed, 20 Dec 2017 13:08:11 +0000
Message-ID: <31965.c353058590@nixpkgs.nixlore.dev>
In-Reply-To: <31965@nixpkgs.nixlore.dev>
References: <31965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31965#issuecomment-353058590
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR has stalled because it removes the ability to prioritize builds for you, and it is only useful if `0 < NIX_BUILD_CORES < $(nproc)`, but I have not found a single reason for the latter.  On the contrary, I have become more convinced that this will not help with e.g. starving QEMU, see https://github.com/NixOS/nixpkgs/pull/32271#issuecomment-351571748
