From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] magit-annex: provide `external.git`
Date: Tue, 07 Aug 2018 11:25:57 +0000
Message-ID: <44552.c411024034@nixpkgs.nixlore.dev>
In-Reply-To: <44552@nixpkgs.nixlore.dev>
References: <44552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44552#issuecomment-411024034
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IMHO named abstractions that save copy-paste are a good thing (just look at Haskell infra, for example), and `addBuildDepends` LGTM as such an abstraction, but I don't like the fact that `addBuildDepends` itself is duplicated between files. There's a bunch of other duplicated stuff there too.

If I were you I'd make a separate `lib.nix` or whatever with common subexpressions.
