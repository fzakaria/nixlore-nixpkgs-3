From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Remove huge packages
Date: Tue, 01 Jan 2019 01:16:32 +0000
Message-ID: <53092.c450703321@nixpkgs.nixlore.dev>
In-Reply-To: <53092@nixpkgs.nixlore.dev>
References: <53092@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53092#issuecomment-450703321
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For large generated package sets that are only used by a few users, or for large proprietary packages that we may not want to dedicate community resources to, something like @Mic92's NUR seems ideal:
https://discourse.nixos.org/t/introducing-nur-the-nix-user-repostory-share-all-your-nix-expressions/431

It lacks some of the convenience and discoverability of having all of the packages right there in NixPkgs, and as @vcunat mentions import-from-derivation brings a host of issues, but I could see this someday providing frequently updated channels for some of the huge, auto-generated package sets, such as the `emacs`, `texlive`, or `nodejs` ones.

For instance, `texlive` by itself is 2.1M, nearly all of which gets regenerated when we do an annual update.  `emacs` has 6.1M of `melpa` packages as well, which get updated more frequently than the `texlive` packages.
