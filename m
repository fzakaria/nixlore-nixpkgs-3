From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Updated haskell-wreq to 0.3.0
Date: Thu, 11 Dec 2014 12:24:01 +0000
Message-ID: <5293.c66611735@nixpkgs.nixlore.dev>
In-Reply-To: <5293@nixpkgs.nixlore.dev>
References: <5293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/5293#issuecomment-66611735
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I believe the `nox` utility those Travis builds use is sound in principle, i.e. it extracts the list of packages that a certain change affects. Building those locally should give a pretty good idea about the stability of the patches.

Generally speaking, I believe it's sufficient to test some big, important packages like `pandoc`, `git-annex`, and maybe `hakyll`. If those build, then we're on pretty solid ground, IMHO.

Anyway, I pushed your patches to my repository so that Hydra builds them at http://hydra.cryp.to/eval/12509.
