From: "msteen" <msteen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nix-prefetch: init at 0.1.0
Date: Tue, 19 Feb 2019 23:12:15 +0000
Message-ID: <53878.c465350374@nixpkgs.nixlore.dev>
In-Reply-To: <53878@nixpkgs.nixlore.dev>
References: <53878@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53878#issuecomment-465350374
X-GitHub-Login: msteen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I could try and break it in more pieces and comment it some more, but what it does is check if there is something in the nix store that already refers to the source derivation that is about to be realized (i.e. prefetched). If there exist such derivations, and the outputs of those derivations actually exist in the nix store (this does not have to be the case), then we don't have any reason to refetch it. However it could still be the product of building your package with an updated version but outdated hash (so it would have used the old sources), so I check if there is a root to it (outside from generally temporary result roots), then I can be very certain there is no need to refetch the source.

It would have been a really straightforward check it were not for: https://github.com/NixOS/nix/issues/2631

Its usefulness has gone down now that I found out that there is no way to determine the correctness of a hash or whether it is outdated, other than this approximation. Thinking about it again, I think its better to only do this check via a flag, rather than by default. So I would be removing `--force` and replace it for a `--try-local` (or something), what do you think?
