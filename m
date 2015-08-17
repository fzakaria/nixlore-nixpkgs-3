From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell packages not matching broken version should be allowed.
Date: Mon, 17 Aug 2015 19:45:45 +0000
Message-ID: <9287.c131940510@nixpkgs.nixlore.dev>
In-Reply-To: <9287@nixpkgs.nixlore.dev>
References: <9287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9287#issuecomment-131940510
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It would be great if this was caught by hydra tests or something.

Yes, it would. Unfortunately, Hydra simply ignore packages that throw an assertion failure. I wish that weren't the case, but there's no hope changing that behavior in the foreseeable future because having an (mostly) assertion-failure-free Nixpkgs tree that evaluates on half a dozen platorms is an undertaking that would need a small army of volunteers to pull off. As it is now, we'd be swamped in useless error messages even more than we already are. So, well, Hydra is not going to help us with this at the moment.

It _would help_ if the markBrokenVersion'ed package is used as a build input by another build -- in that case assertion errors are not ignored. As is happens, `cmdlib` is used only by other packages that are marked broken themselves, so this case didn't occur.

Generally speaking, I believe that `markBrokenVersion` doesn't accomplish what it was intended to do and that it should be removed altogether. I find myself not using it anymore anyway.

> It's "obsolete" because the auto-generate hackage-packages got a new version from Hackage, right? But if someone is still using a broken version explicitly the broken annotation is still applicable.

I'm not sure whether I follow. What do you mean by "someone still using a broken version explicitly"?

> This issue points out the friction between "maintainer" and "user". In this case, the assert helps the maintainer at the expense of the users.

Again, I don't believe that I understand your point. Why do you think that this override affect users negatively?

> If I understand correctly, the better patch would have been to drop the "markBroken" in the ghc7101 customizations specification.

Yes, that's what I'd recommend doing.

> I could see the use for a script to compare current versions against older references.

Yes, some automated way of catching those updates quickly once they occur would help improve the code base enormously!
