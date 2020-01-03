From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] lib/types: Allow paths as submodule values
Date: Fri, 03 Jan 2020 14:50:03 +0000
Message-ID: <76861.c570593060@nixpkgs.nixlore.dev>
In-Reply-To: <76861@nixpkgs.nixlore.dev>
References: <76861@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76861#issuecomment-570593060
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@roberth Tried that already, but unfortunately not as easy as that. Main problem is that `types.path.check` fails for things that can't be coerced to strings, and I don't see an easy way to fix this (we'd need some `builtins.isCoercibleToString` function). This is why it's in the second place in that `either`.

If you have a decent implementation of `types.path.check` then we could maybe use that instead and hope to fix all such `either` instances instead. But we then still can't fix `either` occurrences outside of nixpkgs.
