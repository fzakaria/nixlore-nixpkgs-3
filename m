From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gsl: 1.16 -> 2.1
Date: Sat, 05 Dec 2015 09:19:45 +0000
Message-ID: <11113.c162163704@nixpkgs.nixlore.dev>
In-Reply-To: <11113@nixpkgs.nixlore.dev>
References: <11113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11113#issuecomment-162163704
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using Nix rather than `grep` to explore the Nix package set sounds like
a good idea.

Here is what `nox-review` does: list all available packages (`nix-env -f
. -qaP --drv-path`) at two different states of the package set (before
and after a particular commit to review), and compute the difference.
This yields the set of packages that are new or whose hash has changed.
