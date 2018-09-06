From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bintools-wrapper, cc-wrapper: infer propagateDoc automatically
Date: Thu, 06 Sep 2018 12:20:20 +0000
Message-ID: <46119.c419072986@nixpkgs.nixlore.dev>
In-Reply-To: <46119@nixpkgs.nixlore.dev>
References: <46119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/46119#issuecomment-419072986
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I bet we could simplify this, but yeah looks good for now.

I'm :-1: on merging this.

Like I said in https://github.com/NixOS/nixpkgs/pull/46115#issuecomment-419031710, I think this is a nice demo that shows how broken those wrappers are on master (`propagateDoc` values are pretty much random), but it makes no sense to merge this PR alone, as it changes nothing w.r.t. the brokenness, but adds a ton of useless workarounds to be a noop.

Fixing brokenness does take a mass rebuild, i.e. #46115.
