From: "errge" <errge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cabal builder: enable SSE2 on i686
Date: Wed, 02 Apr 2014 21:31:52 +0000
Message-ID: <2111.c39386518@nixpkgs.nixlore.dev>
In-Reply-To: <2111@nixpkgs.nixlore.dev>
References: <2111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2111#issuecomment-39386518
X-GitHub-Login: errge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I know that not every i686 has it.  But after reading what is supporting sse (read mainly http://en.wikipedia.org/wiki/SSE2), I think this is a safe bet.

As I explained in the comment in the commit, hashable uses this anyway (https://github.com/tibbe/hashable/blob/master/hashable.cabal#L31) on by default and we don't switch it off.

Has anyone ever complained or filed a bug or pull request on disabling sse2 in nixpkgs build of hashable?  No, although it's a very basic library, it has 163 reverse dependencies on hackage and 13048 downloads.  That's are big numbers for a haskell library, very big.

So before dismissing this change, I'd like you to think again, we don't have any proof for anyone using nixpkgs haskell on an i686 without sse2.  And based on the hashable accident, we have some confidence in the other direction.  On the other hand, everyone is concentrating on x86_64 nowadays where sse2 is the default, and as the math-functions incident showed us today, this can actually hurt the i686 users.  The math-functions library is actually behaving differently on i686 because it's not being compiled with this flag.  There is also some performance gains with sse2, but I don't know if they are big or not.  I'd mainly like to have this change to have the similarity with the amd64 platform and so that I won't have to debug obscure floating point excess precision issues again.

Switching on sse2 is the only known workaround for i686 GHC to fix the excess precision issue, unfortunately.

Would you be more acceptive if this were a flag for the user to switch off, so we would ship sse2 by default, but would give the option to switch it off for users who really want to?
