From: "garrison" <garrison@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Remove old Julia versions
Date: Wed, 05 Dec 2018 04:02:34 +0000
Message-ID: <51506.c444351047@nixpkgs.nixlore.dev>
In-Reply-To: <51506@nixpkgs.nixlore.dev>
References: <51506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51506#issuecomment-444351047
X-GitHub-Login: garrison
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Many Julia packages aren't updated for 1.0, or even 0.7

Is this still true?  What packages, specifically?

In my opinion
- ~~1.0.1~~ 1.0.2 should be made the default version immediately on nixpkgs master
- I would be fine with earlier versions being dropped as well on nixpkgs master.  Those that need them can install from older versions of nixpkgs
- julia 0.7 and 1.0 actually overspecify their dependencies, last I looked.  Many pieces of the standard library were moved to packages, so FFTW, arpack, and a few others are not actually required on 0.7 and higher.
- EDIT: Also, it would be nice if aliases are set up such that `julia` -> `julia-1` -> `julia-10`, so that multiple minor versions of julia can be installed in parallel in the future without the names breaking.
