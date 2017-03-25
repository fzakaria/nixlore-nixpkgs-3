From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] Drop Qt 5.5 and Qt 5.7 from master
Date: Sat, 25 Mar 2017 12:51:55 +0000
Message-ID: <24299.c289209869@nixpkgs.nixlore.dev>
In-Reply-To: <24299@nixpkgs.nixlore.dev>
References: <24299@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24299#issuecomment-289209869
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Shouldn't we drop them in 17.03 then, too?

Maybe. We can safely drop Qt 5.7 because the packages I pinned to Qt 5.6 seem to work fine (there were only three).

On the Qt 5.5 front, I fear I broke several packages upgrading them to Qt 5.6, like some of the proprietary packages. I will check this and see.

> The default was changed to 5.6, so this can be applied to release too. Yay!

Yes, sorry about that! I always intended 17.03 to be based on the Qt LTS release; I think that snuck into the release branch because I merged it to master right before the branch-off. 😄 

> afaik there is an applied qt-5.7-patch which enables qtmultimedia on darwin. We should diff 5.7 and 5.8 for such patches and take them over to 5.8 in order to have proper darwin support.

OK, I'll go back and pick that up. Thanks for pointing that out!

> Very much yes for this, after it gets merged I want to make another attempt at unification of Qt builders (the lesser there are distinct versions the better).

In one of my pending branches, I have eliminated the separation between Linux and Darwin setup hooks and the like. That doesn't address the differences between versions, but it's a start.
