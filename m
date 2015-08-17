From: "kquick" <kquick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Haskell packages not matching broken version should be allowed.
Date: Mon, 17 Aug 2015 19:18:29 +0000
Message-ID: <9287.c131934661@nixpkgs.nixlore.dev>
In-Reply-To: <9287@nixpkgs.nixlore.dev>
References: <9287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/9287#issuecomment-131934661
X-GitHub-Login: kquick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti: Ahh, nowI understand the purpose. Some thoughts on the matter:

1) With the latest nix-channel unstable, this was causing an assertion for my local project that used cmdlib.  It would be great if this was caught by hydra tests or something, but I understand it's difficult to guarantee that every single hackage package gets evaluated as part of the build.

2) It's "obsolete" because the auto-generate hackage-packages got a new version from Hackage, right?  But if someone is still using a broken version explicitly the broken annotation is still applicable.  This is one area that nixpkgs doesn't really address: there is not really a per-package history, just a concept of "current", so from that perspective then yes, the broken annotation of the older version is no longer needed.

3) This issue points out the friction between "maintainer" and "user".  In this case, the assert helps the maintainer at the expense of the users.  I'd suggest that this is the wrong direction, but I can certainly see the need for eliminating cruft from the maintainer's side.

If I understand correctly, the better patch would have been to drop the "markBroken" in the ghc7101 customizations specification.  Perhaps a comment in lib.nix with essentially the text in your comment above would have helped lead me to this more correct conclusion.

Longer term, I could see the use for a script to compare current versions against older references that would help change the weighting in #3 towards user over maintainer, but I suppose that's something to put on someone's "free time" list.  Anyone have one of those that's empty?  :-)
