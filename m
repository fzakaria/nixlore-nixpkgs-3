From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libredirect: do not redirect dlopen by default
Date: Sat, 04 May 2019 02:34:43 +0000
Message-ID: <60869.c489286815@nixpkgs.nixlore.dev>
In-Reply-To: <60869@nixpkgs.nixlore.dev>
References: <60869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60869#issuecomment-489286815
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You really can't perform `dlopen` from one shared library with the behavior you'd get in another.  Particularly the search paths used actually depend on some notion of which library caused the search!
it's a big mess, but at least this aspect of the madness is described here: https://wiki.debian.org/RpathIssue .

I have better references around but can't find the one I'm thinking of :innocent:.  Anyway avoiding the need to "emulate" such behavior is probably the best course of action! I think I'd rather build networkmanager twice instead :P.
