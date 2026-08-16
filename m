From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] lib.options: add `optionToDoc`
Date: Sun, 16 Aug 2026 21:36:29 +0000
Message-ID: <553364.c5309794392@nixpkgs.nixlore.dev>
In-Reply-To: <553364@nixpkgs.nixlore.dev>
References: <553364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553364#issuecomment-5309794392
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260816213629.87R6oDk5RyCXDv2nIYpAxWQoh-UXKfJeh6ygUmEWyjQ@z>

> Also, I'm wondering if we could get rid of "loc" and "name" even.

Seems like a good idea to start small.
I'd like the idea of getting a structured representation of what the "option path" really means, unambiguously, but that wouldn't be loc, but something that holds a bit more information.
To avoid a breaking change or "polluting" the data structure with redundant old representations, we could just remove it for now.

> you could split a string

Splitting a string is one the worst things to require, in my book. I'd say gather up the individual names from the tree... but now I see `"<name>"` is not in attribute name position anywhere.

Not sure. `loc` is the least lossy and easiest to handle representation at this moment, as it can unambiguously handle attribute names with periods without any parsing or unescaping.

So yeah, not entirely sure what's the best course of action. Maybe we just accept `name` and `loc` because it makes it possible to use the new code as the implementation of the old interface?
