From: "jameysharp" <jameysharp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome-builder: add ctags
Date: Sun, 16 Sep 2018 01:11:05 +0000
Message-ID: <46594.c421665835@nixpkgs.nixlore.dev>
In-Reply-To: <46594@nixpkgs.nixlore.dev>
References: <46594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46594#issuecomment-421665835
X-GitHub-Login: jameysharp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I find this argument about ctags convincing, and it's also possible I was wrong to argue to the contrary for other build-time dependencies.

Perhaps the rule should be this: anything that upstream gnome-builder tries to detect while running the meson configure script should be a packaging dependency here.

My fear was about trying to track down all gnome-builder's subprocess invocations that assumed that at runtime various tools would be on `$PATH`. I was worried that trying to locally patch all of those references would be a maintenance problem. But that doesn't apply to ctags in this case.

It's also possible that some of those run-time dependencies should be turned into build-time dependencies. If it really only makes sense to use one version of a tool on a given platform, I'd expect that upstream would accept patches doing so, and then there's no need to maintain the large patches I was worried about here in nixpkgs.

In short: @jtojnar, my suggestion would be to go ahead and merge this pull request, and we can think about whether this reasoning applies to other tools later.
