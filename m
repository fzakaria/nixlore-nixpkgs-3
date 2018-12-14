From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Don't fail on haskell configure warning
Date: Fri, 14 Dec 2018 18:06:54 +0000
Message-ID: <51971.c447405778@nixpkgs.nixlore.dev>
In-Reply-To: <51971@nixpkgs.nixlore.dev>
References: <51971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51971#issuecomment-447405778
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I really don't understand this.

First, again I ask why this is a nixpkgs issue? If you think Cabal is wrong here then shouldn't we fix it there?

Second, `If it's possible to compile and link an executable that will break at runtime or behave strangely at runtime` is *way* too high a bar! If package `foo` has a type `Foo` with a `Show` and `Read` instance, could I `show` a `Foo` from `foo-1.0.0` and try to `read` the resulting string back into a `foo-2.0.0` `Foo` and have issues? Of course,but that's true for any number of otherwise reasonable widely used features. Can I accidentally pass a `Foo` from `foo-1.0.0` to a function expecting a `foo-2.0.0`? No, and that's not based on "someone's feelings", that's based on how type namespacing actually works. What kind of "deep technical analysis" would satisfy you, why don't you think there's "deep understanding of the problem", what specific question would a ghc developer be able to help us answer? As things currently stand this seems like a very vague objection that we can't possibly address no matter how big or small of an issue this actually is in practice.

Third, there are real use cases that are doing a completely reasonable thing here that are broken by this. If this approach is not OK, what do you suggest we do?
