From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arelle: enable only on python 3.4 (merge as necessary)
Date: Tue, 19 Sep 2017 11:35:12 +0000
Message-ID: <29420.c330511791@nixpkgs.nixlore.dev>
In-Reply-To: <29420@nixpkgs.nixlore.dev>
References: <29420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29420#issuecomment-330511791
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

***TLDR**: merge this if the root cause of the problem on py36 is not solved before release 17.09. I'm taking a break.*

Ok, the current situation is arelle on python3.6 works on the master branch, but for some reason, it does not build on the release branch. The cause of the problem seems to be outside the arelle build definition, considering that the arelle directory is the same in both branches.

If the problem causing the failure persists until the release, please merge this PR. Arelle is a 'niche' package that I have introduced into nixpkgs only recently. Normal users will use it on 3.4 ('official' version) anyway, because that's the definition of `pkgs.arelle`. Python 3.6 support is only relevant for developers who must use the latest Python for some reason. I don't expect this group of people to exist. If they do exist, they can use nixpkgs master instead. Very hypothetical. Please worry about relevant nixpkgs issues instead.

I'm taking a break, so someone else should make the decision if necessary.
