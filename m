From: "wmertens" <wmertens@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Handbrake 0.9.9
Date: Sun, 18 May 2014 10:21:51 +0000
Message-ID: <2487.c43436240@nixpkgs.nixlore.dev>
In-Reply-To: <2487@nixpkgs.nixlore.dev>
References: <2487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2487#issuecomment-43436240
X-GitHub-Login: wmertens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah the pre-download is what Debian does, but they missed the
non-free-ness because of it.

Furthermore most patches were accepted upstream plus other patches so it
doesn't make sense for handbrake to use the older version.

And there are several libraries that are unmaintained, where the handbrake
patches do make sense for any package using the libraries.

On May 18, 2014 10:09 AM, "Bjørn Forsman" notifications@github.com wrote:

> @wmertens: Yes, if the patches in the dependencies were off by default,
> that would make it easier/safer to merge, IMHO. But then, is it worth
> moving the patches out of the handbrake expression and into the separate
> dependencies? I guess it would also be possible to pre-download (with
> fetchurl) all the stuff that handbrake wants and just let it build
> everything locally. That would make merging a no-brainer, I think.
> 
> I don't really know what's best here... I don't know these dependencies
> and I don't really feel like the right person to decide. Other maintainers
> are welcome to comment!
> 
> Btw, thanks for splitting up the pull-request in smaller commits.
> 
> —
> Reply to this email directly or view it on GitHub.
