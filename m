From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03's nixStable can't be used to build 17.03
Date: Tue, 04 Jul 2017 17:33:51 +0000
Message-ID: <26600.c312924174@nixpkgs.nixlore.dev>
In-Reply-To: <26600@nixpkgs.nixlore.dev>
References: <26600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26600#issuecomment-312924174
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm uncomfortable patching our "core" utilities to do non-standard things silently.  Giving them a name like "fake-suid-coreutils" or something would help IMO but I think addressing these in all of our derivations is the right answer, even if it's a bit of a chore and noisy.  Let's see if you folks agree with my reasoning:

Every instance that is patched is a divergence from the build system's normal behavior, and for that reason deserves an explicit mention in the derivation expression IMO.  Just how patches aren't taken from a global patch lookup table (usually :P), the explicit and local specification of what is being changed is IMHO more important than refactoring all these into a magical coreutils that hides these changes.

While all the changes made as part of this issue /appear/ to be nothing but tedious fixes, every one of them signifies that the resulting output **will not behave as the upstream author intended** regarding special permission bits or application of user/groups that don't exist.  Many of these had to be dealt with elsewhere, perhaps after a confused user wondered why a packaged piece of software didn't act as expected (since a suid wrapper wasn't created for it, maybe).

Basically I think making these fail immediately is actually a good thing as it forces someone to sit down and determine how to handle this behavior.  Silently squashing the problems seems appealing (elegant even) for the set of software we already support since for the most part we've already addressed how to handle them re:wrappers and whatnot, but for new software that won't be the case.  Furthermore mentioning it in the derivation has an important locality property that helps when updating packages.

Thoughts? :)
