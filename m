From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghcWithHoogle no longer include any packages but the default set
Date: Thu, 22 Jun 2017 07:40:39 +0000
Message-ID: <26760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26760
X-GitHub-Login: jwiegley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti @shlevy: I rebuild pretty much nightly, and some time between these two generations, `ghcWithHoogle` was broken:

```
 211   2017-06-10 21:25:38
 212   2017-06-11 05:51:30
```

These are PST local. I haven't been able to track down which commit yet, but reverting @shlevy 's `developPackage` changes doesn't seem to fix the problem (for what I can tell so far).

In generation 211, `ghcWithHoogle` includes `fgl`, for example, one of the packages I passed as an argument.  In generation 212, it includes almost no packages at all except for `base`, `ghc`, and a couple of others.

I've read through the commit log between these dates (using `git log --date=local`), but nothing stood out to me.  If I have time tomorrow I'll try to `bisect` this, but I likely won't be able to until the weekend.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26760
