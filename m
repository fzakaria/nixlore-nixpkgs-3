From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: Make all usage of python2Packages explicit
Date: Sun, 18 Aug 2019 11:33:17 +0000
Message-ID: <61142.c522313713@nixpkgs.nixlore.dev>
In-Reply-To: <61142@nixpkgs.nixlore.dev>
References: <61142@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61142#issuecomment-522313713
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's good that we're going to be explicit about which version is used, however, I don't think this is the right approach.
> 
> In the past many expressions were modified to use `python2Packages` to indicate they are _not_ compatible with Python 3, with the idea that we may eventually set `python = python3;`.
> 
> The latter never happened and is unlikely to happen as well, however, by making the proposed change we may be taking a step backwards in identifying what packages can use Python 3.
> 
> Therefore, I think instead we should set `python = python3;` (in a temporary branch/job), identify what packages get broken by this, and use `python2Packages` for those.

You can go ahead and try that, I think it's unlikely that this will happen and even more unlikely that it will see any significant community involvement.
My intent with this PR was to set us up so we can incrementally change 2 -> 3. 

As it currently stands we're branching off for 19.09 in ~2 weeks, a release during which Python 2 _will_ go EOL and Python 2 still very much a default.

Since this has bit-rotted so much by now I'm closing it, even though I'm still in favour of the approach taken.

I'm unlikely to do much more work on the Python package sets, it's far too demotivational.
