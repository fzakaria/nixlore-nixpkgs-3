From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustup: wrap bindgen to find header files in a nix-shell
Date: Sat, 25 Aug 2018 17:26:30 +0000
Message-ID: <45330.c415984438@nixpkgs.nixlore.dev>
In-Reply-To: <45330@nixpkgs.nixlore.dev>
References: <45330@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45330#issuecomment-415984438
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sorry for the delay getting back to you; this fell off my stack for a while.

> I agree, but this is beyond my bash skills.

Can you add leave a comment explaining that this behavior is unintended instead, then?

> Anyway, we only add -isystem arguments when the user should only use -I so they commute most of the time (as far as the "headers only" usage of bindgen is concerned)

It could still be an issue with e.g. `-D`/`-U`, though admittedly that's likely rare. The PR as-is will certainly be a drastic improvement regardless.

> `-x` is not a valid bindgen option so this is fine. This helps keep the wrapper short and simple.

The concern is that might change in the future without any of us noticing.

> please tell me if you want to keep the second commit

Seems like a good thing to have, unless there's prospects of upstream making the tests more portable themselves.
