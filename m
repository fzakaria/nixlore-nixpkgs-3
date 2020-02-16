From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Improve callPackage error message!
Date: Sun, 16 Feb 2020 16:10:53 +0000
Message-ID: <79877.c586723868@nixpkgs.nixlore.dev>
In-Reply-To: <79877@nixpkgs.nixlore.dev>
References: <79877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79877#issuecomment-586723868
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The time to evaluate `nix-instantiate nixos/release-combined.nix -A tested` with 4 samples (stats calculated with [sta](https://github.com/NixOS/nixpkgs/pull/78141)):

| state | min | max | mean | stddev | stderr |
| --- | --- | --- | --- | --- | --- |
| Before PR | 211.659 | 217.278 | 214.293 | 2.61731 | 1.30866
| After PR | 211.653 | 217.456 | 214.504 | 2.19853 | 1.09927

So I think it's safe to say that performance is influenced minimally by this.

Edit: Updated stats to discard the first sample for warmup
