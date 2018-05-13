From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python: introduce `config.pythonPackageOverrides` for proper overrides
Date: Sun, 13 May 2018 17:13:45 +0000
Message-ID: <40417.c388641870@nixpkgs.nixlore.dev>
In-Reply-To: <40417@nixpkgs.nixlore.dev>
References: <40417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40417#issuecomment-388641870
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sorry, but when somebody says "RFC" I can only hear "please, go away". Especially when the whole change is less than ten lines of code (duplicated four times because there are four almost identical python expressions).

At which point you might realize you forgot something and you want to again change your interface. Let's consider an example.

> If you have some technical arguments against this style I'd like to hear them out. If you think we should fix Haskell infra instead, I'm would be ok with that. But if not I outlined why I prefer Haskell style above (it can express everything I can come up with and it is simpler).

I have no technical reason against using
```
overrides ? config.pythonPackageOverrides or (self: super: {})
```
except that, when we do a refactor, we should provide a simpler way to have multiple overrides of a sub package set, e.g. if I have an overlay A that changes `pythonPackages`, and an overlay B that does so as well, then I don't want it to remove the changes made by A.

> I'd like to be able to do ...for everything I use 

This is about the common interface. There are more package sets than Haskell and Python. We should also take those into account when designing said interface.

> Btw, if we rewrite the whole nixpkgs into this style then you won't really need the `config`, because you could then just `.override` the top-level package set itself with something like

There you go. That is exactly the kind of thing to have an RFC for. To agree on a common direction. I'm pretty sure there will be lots of agreement so it could go fast.
