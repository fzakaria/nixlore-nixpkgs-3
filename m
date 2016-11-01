From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Improve memory consumption of overriding functions
Date: Tue, 01 Nov 2016 15:43:03 +0000
Message-ID: <19815.c257601535@nixpkgs.nixlore.dev>
In-Reply-To: <19815@nixpkgs.nixlore.dev>
References: <19815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19815#issuecomment-257601535
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aneeshusa my plan for `overrideDerivation` is to completely remove it.  The only reason we need it is because we execute the `mkDerivation` function.  The idea would be to replace the `mkDerivation` call by the definition of one attribute inside the attribute set which is currently given as argument to `mkDerivation`.  With this scheme, `overrideDerivation` can be replaced by the update (`//`) operator.  Doing so will remove all the hunks that have to be kept-alive for potentially evaluating `overrideDerivation` on most derivation.
