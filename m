From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib: Add lib.maintainer-groups
Date: Fri, 01 Nov 2019 11:42:46 +0000
Message-ID: <72125.c548759606@nixpkgs.nixlore.dev>
In-Reply-To: <72125@nixpkgs.nixlore.dev>
References: <72125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72125#issuecomment-548759606
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe renaming it to `lib.teams.freedesktop.members` would be little bit nicer to type. 

Eventually, we would like to be able to just add a group directly to the `meta.maintainers` list but that would require changes to OfBorg and Hydra. (Though it should not be a difficult change, just merging and deduplicatiom.) We can leave that for future PRs when this proves useful.

One disadvantage of the current implementation is that it is not possible to find out all packages maintained by a group. That would be useful for `maintainers/scripts/update.nix`. Maybe we should go directly to phase two as described above.
