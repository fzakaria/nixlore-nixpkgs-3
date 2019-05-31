From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging up CLING (or dealing with multiple external sources in a single package)
Date: Fri, 31 May 2019 15:35:13 +0000
Message-ID: <29661.c497754676@nixpkgs.nixlore.dev>
In-Reply-To: <29661@nixpkgs.nixlore.dev>
References: <29661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29661#issuecomment-497754676
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the feedback loop for trying is not short, it takes more than one hour to compile on my machine :-)

For starters you just need to make it build outside of nix. Also could try using ccache to speed things up.

> @veprbl with your experience of ROOT, don't you think it is strange that cling may rely on some gcc header files?

cling may not need those, but libc and/or the C++ standard library can include them.

There is always a possibility that the crash is unrelated to missing header files. cling is not supposed to crash because of those.
