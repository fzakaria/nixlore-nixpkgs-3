From: "kclejeune" <kclejeune@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] release.nix: restore devenv and cachix as channel blockers
Date: Wed, 30 Dec 2026 23:58:15 +0000
Message-ID: <609195.c8238661622@nixpkgs.nixlore.dev>
In-Reply-To: <609195@nixpkgs.nixlore.dev>
References: <609195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609195#issuecomment-8238661622
X-GitHub-Login: kclejeune
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261230235815.rGgClgpWHU1OJaaGLTwoGTrDouL8M61eA3WvFfIhhKc@z>

> I would not classefy those 2 as core part of nixpkgs (the section you added them to) and I don't relealy see what addtional sanity checks this 2 bring us here.
> 
> > I am going to fix this package if it breaks, please don't remove it from release and many many people depend on it.
> 
> We have so many packages that also would qualify for this what makes this so special?

hi there @jopejoe1 -- I'm not an active `devenv` user, but nonetheless I'm an individual who who relies extensively on nixpkgs and cares about its future success, both personally and professionally, and...I have some questions?

can you elaborate on what specific motivation led to this point? as far as I understand, you: 
1. opened [release.nix: clean up channel blockers and add reasons](https://github.com/NixOS/nixpkgs/pull/588573/changes/2733a44bbd5bc983da21111a37d9c8689778c0fa)
2. took no real feedback, nor did you provide time to address feedback even if there had been any, and provided no reasons for the removal of `devenv`?
3. you...seemingly also the removal of `cachix`, which is one of the primary public free caching mechanisms within the entire nixOS community 
3. denied restoring `devenv` based on...seemingly nothing? grounded in current NixOS governance / nixpkgs maintenance policies?
4. notably, you also left programs like `audacity` in the blocking changeset, despite `devenv` affecting a considerably larger portion of the target NixOS audience than a program like `audacity`
5. ignored the fact that `devenv` is a real project with a non-trivial number of active users, who will *very much notice* if the project breaks, which will reflect poorly on `nix` and nixpkgs, rather than `devenv` itself?

respectfully, what is going through your head right now? do you *want* users who trust your package set? and your releases? and if so...what on earth are you thinking?
