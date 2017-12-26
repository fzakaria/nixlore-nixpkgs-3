From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Revert "haskellPackages.{SC,sc}alendar: nullify to fix ofborg eval"
Date: Tue, 26 Dec 2017 21:28:12 +0000
Message-ID: <33089.c354015042@nixpkgs.nixlore.dev>
In-Reply-To: <33089@nixpkgs.nixlore.dev>
References: <33089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33089#issuecomment-354015042
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> As far as I am concerned, the source of the problem is the fact that the bot evaluates explicitly broken packages!

I agree with @vcunat. This is the _only_ `broken` package which doesn't even evaluate. What do you think about @pbogdan's other workaround:

```
  scalendar = markBroken (super.scalendar.override { SCalendar = null; });
  SCalendar = markBroken (super.SCalendar.override { scalendar = null; });
```

This isn't just about the package being broken, this is about the package being impossible, which I think deserves special attention.

**Update** that said, if you think we shouldn't be checking even broken packages to properly eval, we could talk about it?
