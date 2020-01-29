From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] perlPackages.TimeDate: use fetchpatch instead of storing the patch
Date: Wed, 29 Jan 2020 12:30:54 +0000
Message-ID: <78769.c579734645@nixpkgs.nixlore.dev>
In-Reply-To: <78769@nixpkgs.nixlore.dev>
References: <78769@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78769#issuecomment-579734645
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think the advantage of fetching a patch from upstream is that it makes it clear that the patch is not a nixpkgs-only thing. It also makes it clear when to remove the patch when you upgrade the package. Namely, when commit https://github.com/atoomic/perl-TimeDate/commit/4b67ccbdc1846620470ca524a5f3e2afd7b33f66 is merged in the release.  With a local patch this takes more work to figure out.
