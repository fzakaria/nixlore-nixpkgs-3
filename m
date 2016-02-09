From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix emacs-24.5 build on OS X
Date: Tue, 09 Feb 2016 20:36:51 +0000
Message-ID: <12864.c182050362@nixpkgs.nixlore.dev>
In-Reply-To: <12864@nixpkgs.nixlore.dev>
References: <12864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12864#issuecomment-182050362
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hold on, people are reading too much into this pull request.

If you refer back to the bug I filed (#12863), you'll see that I only reported a build failure for emacs24Macport. The problem is this:

`unexec: not enough room for load commands for new __DATA segments (increase headerpad_extra in configure.in to at least 11B8)`

A [quick Google search](https://www.google.com/#q=unexec+not+enough+room+for+load+commands+os+x) shows that this is a common problem building Emacs on OS X (irrespective of the Macport patches) and is easily fixed by increasing headerpad_extra at link time.

All this pull request claims to do is fix that build problem. I didn't claim that it makes emacs24Macport work for those for whom it didn't previously work, so if you're wondering how I did that or what my process was for debugging that -- I didn't and there was none!

---

As for actually running emacs24Macport, I've been using it successfully (more or less) since I started using Nixpkgs on my Mac. Sometime in the last 2 or 3 months, it started crashing occasionally (but not always) immediately after launch. If I recall correctly, this was sometime around the time when I started using `build-use-chroot`, on 2015-10-30, according to my git logs.

I stopped using `build-use-chroot` on 2015-12-26 and have not re-enabled it since. I was having lots of problems building things, and I seem to recall vaguely that emacs24Macport started crashing more frequently after launch, but I can't be sure about that.

Meanwhile, emacs24Macport works well enough for me in practice to continue using it daily. It's my main Nix/Haskell development environment and it runs for days on end with no issues. The only time it crashes is when I launch it and then shortly thereafter I switch to another Space for a bit. Sometimes when I come back to the Emacs Space, it's gone.

My work-around is just to start using it immediately, say by loading up a Haskell source file and launching the Haskell Mode REPL. Then it runs like a champ, even after I switch Spaces, until I quit it manually.

But this pull request has nothing to do with emacs24Macport's run-time issues, and if the fix here actually makes emacs24Macport work for @gridaphobe, I have no idea why that would be the case.
