From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Don't fail on haskell configure warning
Date: Fri, 14 Dec 2018 17:54:59 +0000
Message-ID: <51971.c447402328@nixpkgs.nixlore.dev>
In-Reply-To: <51971@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971#issuecomment-447402328
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think it's fine to remove that check if, and only if, the compiler can guarantee that all improper uses of multiple versions of the same dependency will be caught and lead to an error at compile time or at link time.

If it's possible to compile and link an executable that will break at runtime or behave strangely at runtime, then we cannot remove that check.

I would like this answered in a reasonably deep technical analysis, i.e. I'm not excited about trusting someone feelings about this topic. I'd like evidence of some deep understanding of the problem we're taking about. Preferably, we would get a ghc compiler developer to answer that question with some degree of conviction.
