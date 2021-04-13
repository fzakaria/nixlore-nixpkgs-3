From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: clasp-common-lisp
Date: Tue, 13 Apr 2021 16:44:20 +0000
Message-ID: <47158.c818883287@nixpkgs.nixlore.dev>
In-Reply-To: <47158@nixpkgs.nixlore.dev>
References: <47158@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47158#issuecomment-818883287
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

***@***.*** i'm planning to play around with clasp on nixos, and considering updating the nix package.

Last time I looked I failed to decide what is even the current upstream branch or tag most recommended to package…

>but before i get into it, a question: why did you move the fetching of the dependencies into the nix package, instead of just leaving it for `./waf configure` to fetch them? is this necessary? if not necessary, then is it worth it? this way each update of clasp requires a substantial copy-pasting from the `wscript`...

I guess in the ideal world we would auto-convert…

Just running waf and letting it fetch is not really a nice option, because network access is only allowed in fixed-output derivations. In principle you could of course move the fetch into a separate derivation, let it fetch everything and the kitchen sink, and checksum the result. This might be fragile in some interesting ways if the exact version fetched depends on something remote.
