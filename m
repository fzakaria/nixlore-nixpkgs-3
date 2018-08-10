From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] treewide: enable working, fix fixable, disable broken tests
Date: Fri, 10 Aug 2018 13:56:35 +0000
Message-ID: <44825.c412089962@nixpkgs.nixlore.dev>
In-Reply-To: <44825@nixpkgs.nixlore.dev>
References: <44825@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44825#issuecomment-412089962
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I rebased the fixes to comments and added all the required patches to build all the packages this touches with `doCheckByDefault` enabled (unless they conflicted, those I will respin later). I also built all of said packages.

So, in short, I think this should be ready to merge, but even if you see no issues, please wait till noon UTC tomorrow, just in case.

@matthewbauer

> This looks like we should just leave off it isn't working.

Yep, removed.

> I think it's considered more portable to do ```stdenv.shell``` instad of ```${bash}/bin/bash.

Done.

> This might still be needed when stdenv.hostPlatform /= stdenv.buildPlatform;

Nope, before this `doCheck` was set to `true` so that code was never ever run.

@jtojnar

> Could you keep the comment?

Done.

The original version is kept as `docheck/continues-in-a-big-way-v1` branch in my repo for `diff`ing.
