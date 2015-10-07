From: "timbertson" <timbertson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ipython: add darwin-specific dependencies
Date: Wed, 07 Oct 2015 10:10:34 +0000
Message-ID: <10250.c146139597@nixpkgs.nixlore.dev>
In-Reply-To: <10250@nixpkgs.nixlore.dev>
References: <10250@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/10250#issuecomment-146139597
X-GitHub-Login: timbertson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@FRidh thanks, for the tip - I've disabled it on pypy now.

I think travis actually failed because I missed the dependency on `ncurses`. `gnureadline` builds without it on darwin, but not on linux. I'm assuming that's actually due to impurities in the darwin stdenv, so I've included the dependency on all platforms now.
