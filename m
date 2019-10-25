From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: haskell: failure building hoogle env
Date: Fri, 25 Oct 2019 13:55:24 +0000
Message-ID: <71900.c546364168@nixpkgs.nixlore.dev>
In-Reply-To: <71900@nixpkgs.nixlore.dev>
References: <71900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71900#issuecomment-546364168
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@v217 Sorry you've been having this issue.  I think the debugging you've been doing seems to indicate this isn't a Haskell-related problem, but instead probably something like #29778.

In that issue, some people have been able to patch nix to get rid of this problem.  I suggest you attempt to patch nix in a similar way (and ask for help on that issue if you can't figure out how to do this), and see if it fixes the problem with using `ghcWithHoogle`.

(Of course, as a quick workaround, maybe you could just use `ghcWithPackages` instead of `ghcWithHoogle`.  That might not trigger the bug you're seeing above.)

I'm going to close this, since it doesn't appear to be a Haskell-related problem (but instead should be #29778), but if you think this actually _is_ Haskell-related, please feel free to re-open it.
