From: "twhitehead" <twhitehead@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] top-level: Duplicate overlaying unless stdenvOverrides comes last
Date: Wed, 31 Jan 2018 04:01:32 +0000
Message-ID: <34332.c361816917@nixpkgs.nixlore.dev>
In-Reply-To: <34332@nixpkgs.nixlore.dev>
References: <34332@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34332#issuecomment-361816917
X-GitHub-Login: twhitehead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Not sure I fully understand the "move `stdenvOverrides` into _all-packages.nix_" comment.  A couple of comments that may be relevant though

1. The stdenv override varies by boot stage so at least what is overridden needs to be declared in the stdenv stage files (i.e., I don't  think it can be  entirely  moved into _all-packages.nix_).
2.  There is an existing mechanism to only apply an override to the last stage.  This is done via the `allowCustoOverrides` attribute.  Currently only the `configOverrides` uses this.

I would also note that we would appreciate not having the overlay functionality too artificially limited as we are looking to use it to overlay (potentially quite deeply) [HPC packages and tweaks](https://git.computecanada.ca/nix/ccpkgs) onto the standard nix package set
