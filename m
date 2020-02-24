From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openssh: 8.1p1 -> 8.2p1
Date: Mon, 24 Feb 2020 18:17:58 +0000
Message-ID: <80196.c590474909@nixpkgs.nixlore.dev>
In-Reply-To: <80196@nixpkgs.nixlore.dev>
References: <80196@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80196#issuecomment-590474909
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm unable to work out a suitable fix, but just so folks are aware:
IIRC openssh+libfido2 causes eval infinite loop on musl-based
configurations, by means of NetBSD tool trying to fetch its source
via our fetchcvs which has openssh injected.

I'm not sure how to best resolve this, I tried a few things but
ultimately ran out of time and rebuild-power so it's on my "revisit"
pile.

Maybe gitMinimal doesn't need fido-enabled openssh?
* a144c0ef19ba51e24e436917683503c819e69449
(this helps via different route, maybe?)

Since netbsd CVS source doesn't need openssh AFAIK,
openssh-less fetchcvs and use it for these:

* 86c261db6d1eb2e7dd1471aa90e0ba6bdee45039

Or look at the problem and come up with a more coherent solution :).

Hope this helps, sorry can't tackle this myself for the next weeks :/.

On Mon, 24 Feb 2020 10:01:40 -0800, Pavol Rusnak <notifications@github.com> wrote:
> Since #80909 was just merged, I updated my PR to enable FIDO2 support for Darwin too (replaced `optional stdenv.isLinux` with `optional stdenv.isUnix`).
>
> --
> You are receiving this because your review was requested.
> Reply to this email directly or view it on GitHub:
> https://github.com/NixOS/nixpkgs/pull/80196#issuecomment-590467946Non-text part: text/html
