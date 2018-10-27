From: "pmiddend" <pmiddend@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.imageio: 1.6 -> 2.4.1
Date: Sat, 27 Oct 2018 16:06:30 +0000
Message-ID: <49147.c433633161@nixpkgs.nixlore.dev>
In-Reply-To: <49147@nixpkgs.nixlore.dev>
References: <49147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49147#issuecomment-433633161
X-GitHub-Login: pmiddend
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda It's a good point. I found out that setting `IMAGEIO_USERDIR="$TMP"` solves the problem, _but_ then the tests begin downloading images from the web. Now, one might be able to download the images in the nix derivation, but...that seems a bit overkill, in my opinion.
