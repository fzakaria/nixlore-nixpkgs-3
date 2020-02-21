From: "cdepillabout" <cdepillabout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hakyll-contrib-hyphenation: jailbreak
Date: Fri, 21 Feb 2020 01:15:35 +0000
Message-ID: <80397.c589451899@nixpkgs.nixlore.dev>
In-Reply-To: <80397@nixpkgs.nixlore.dev>
References: <80397@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80397#issuecomment-589451899
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Infinisil I thought about this for a couple days.  I think this is a tricky question.

To start off, I should say that I've been helping with the Haskell stuff for the last couple months, and my number one priority has been reducing the burden on @peti.  I think he is the one that spends the most time fixing up stuff on the `haskell-updates` branch.

An easy way to reduce his burden is to get stuff fixed upstream, and put ample comments on stuff that is not (yet?) fixed upstream.

Also, if we get stuff fixed upstream, then it normally benefits all Haskell users, not just people using nixpkgs.  Since most of the people that contribute Haskell-related fixes to nixpkgs are Haskellers, my guess is that most people want to fix contribute to and fix things for the entire Haskell community, not just nixpkgs.

I try to take this on a case-by-case basis though.  For a contributor that is not a Haskeller and just wants to fix a bug in pandoc, for example, I'll sometimes do the upstreaming-fixes part myself.

-------------------------------------------

As for whether or not fixing bounds is a waste of time, I'm not too sure.

In the Haskell community, there are many people who use overly-restrictive upper and lower bounds.  However, there are also people who use bounds to mean, "My package really can't use this dependency of a given version".

Jailbreaking all Haskell packages would be nice for the first case, but would be actively harmful for the second case.  Doubly so for cases where the package does compile cleanly, but it doesn't work right.  Figuring out what is going wrong, and fixing it in those cases would be pretty difficult.

However, I'm not sure which strategy would lead to less work overall.  The strategy of just jailbreaking everything _could be_ less work.   But we wouldn't be helping the wider Haskell community at all.

The big problem with nixpkgs is that we don't have anything like the cabal solver, which can sometimes find a valid build plan even with overly restrictive upper bounds.  And even if we did have this, we don't have old versions of most packages that we could use.

Also, we currently have a large number of `doJailbreak` that no one has probably audited since it was initially added.  I can't recall ever seeing someone submit an issue about any of these, so I think this is a point in favor of jailbreaking everything by default.

-------------------------------------------

@erictapen 

> but as the latest commit is 5 years ago I'd rather not take the work of creating a bitbucket account and sending them my code

In this case, I definitely agree that trying to send a PR would be too much work.

Can you update this PR to resolve the merge conflict, and also add a comment explaining why this doJailbreak is needed, and why this hasn't been fixed upstream (no release in 5 years)?
