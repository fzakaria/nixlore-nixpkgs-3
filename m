From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: overrideDerivation doesn't propagate passthru which was added by `extendDerivation`
Date: Sat, 08 Sep 2018 13:12:48 +0000
Message-ID: <45933.c419641194@nixpkgs.nixlore.dev>
In-Reply-To: <45933@nixpkgs.nixlore.dev>
References: <45933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/45933#issuecomment-419641194
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It seems like it would make this work, and wouldn't affect the derivation's hash

Everything you supply to `derivation` function does affect the hashes. Maybe I misunderstood what you were trying to say.

Think of `derivation attr` as being equivalent to `attr // { drvPath = drvhash attr; outPath = outhash attr; }` with side-effects.
