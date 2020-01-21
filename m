From: "thoughtpolice" <thoughtpolice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/17] gcc: remove versions 4.9 and 5
Date: Tue, 21 Jan 2020 05:38:43 +0000
Message-ID: <77985.c576526189@nixpkgs.nixlore.dev>
In-Reply-To: <77985@nixpkgs.nixlore.dev>
References: <77985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77985#issuecomment-576526189
X-GitHub-Login: thoughtpolice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When I need to "reintroduce" a previously removed expression, you might be reviewing it and asking me what the hell am I bringing and telling me that it was all already decided in #77985. From the positions of the formal logic my two revert PR's are equivalent, but in reality the outcomes may be not.

Packages are not authored in a void, they have motivations behind why the user wants them, after all. If you're going to bring those packages back, you could start, for example, by explaining *why* you want or need a compiler that was released 5+ years ago when we will still have GCC 6, 7, 8, *and* 9 available, on top of a similar number of Clang versions. It's likely we'll even add GCC 10 and LLVM 10 too, before we get rid of the others. That reasoning you propose may, or may not, be accepted as valid -- but it's a good start. It's not like you're just randomly doing work for *no* reason, I assume?

The arguments for re-introducing broken/removed packages has to be handled on a case-by-case basis. If I remove a 10 line long expression that miscompiled and was broken, and someone re-adds it later on, and I ask "Why are you re-adding this thing that was broken? What's different this time", they might say "Because I'll maintain it now, the fix was easy, there was a fork with maintained versions, it's not hard to support, there are no actual alternatives, and it's useful". Great! Those are all good reasons to keep or re-add a package. The specifics can vary, but that's a start.

This is not that case, and in fact, it is nearly the opposite: this compiler is 5 years old, unmaintained (by upstream and by us), and there are literally a dozen packages that not only serve as legitimate, instant replacements (they compile C code, just like GCC 4.9 does!), they are objectively, literally *better in every way*: they have better security features, better optimizations, better error reporting/diagnostics, they have better *runtime efficiency*, and so on and so forth.

So yes, it's true that if someone came along and they wanted to re-add GCC 4.9, they might be met with more difficulties than if it was kept broken. That's *a good thing*, AFAICS. I would hope if you wanted to re-add GCC 4.8 for some reason, your reasons would be *good ones*, not "just because" or whatnot.

> I'm just claiming that there are reasonable use cases for these expressions.

The only "reasonable use case" you brought up is that other distros use them. But the "use case" for GCC 4.9 in RHEL is that "RHEL users will get pissed off if they get a default compiler change out of the blue and it takes a ridiculously long time to QA those changes", it's not because GCC 4.x is in wide demand from C/C++ programmers everywhere like vintage wine. It's useful, but not for no reason, it's the result of a direct policy decision. It is something that only exists in the world of Red Hat, and can only make sense for us if we think we want to emulate them. I don't think we do. (In fact, as someone who writes C daily for work, at a company that writes a huge amount of C, I can tell you I *adore* all the features available in new compilers.)

Forget about ArchLinux or RHEL though. Really, the core problem, *in this particular case and possibly not any other case*, comes down to this: why on earth are we keeping 1 expression, which is not maintained by upstream, which has no users anywhere, when there are like *ten* functional replacements for it, which are all superior in every perceivable technical way? This hasn't been explained by anyone at all, as far as I can tell, and that fact is all the more reason to delete the old versions, IMO. In fact *I literally am the maintainer* of one of the only packages in the entire package set that needs GCC 4.9 as a hard technical requirement -- and I absolutely do not see a reason to keep it, nor do I think my one (or two) individual packages justify keeping it (and in fact, using GCC 4.9 has other negative consequences for my packages, particularly around linking libraries compiled with 4.9 vs newer versions.)
