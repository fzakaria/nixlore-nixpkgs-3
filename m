From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell: re-enable aarch64, disable parallel builds on that arch.
Date: Sun, 05 Aug 2018 08:33:11 +0000
Message-ID: <44482.c410504733@nixpkgs.nixlore.dev>
In-Reply-To: <44482@nixpkgs.nixlore.dev>
References: <44482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44482#issuecomment-410504733
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The drawback may be fatal on Hydra, as the machine there is weak in single-core performance (but it has 96 cores).  I suppose we can just try that and increase the timeout if needed, like we did for chromium https://github.com/NixOS/nixpkgs/pull/44225.  I just now started the final ghc build on `aarch64.nixos.community` (it has the same HW as the machine on Hydra).
