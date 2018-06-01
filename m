From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Use Nix-builtin fetchurl where possible
Date: Fri, 01 Jun 2018 19:56:14 +0000
Message-ID: <41147.c393992448@nixpkgs.nixlore.dev>
In-Reply-To: <41147@nixpkgs.nixlore.dev>
References: <41147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41147#issuecomment-393992448
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's a good idea. I've added an additional check for the Nix version. I wasn't able to find a good way to check for the builtin:fetchurl feature, so it's checking for Nix version (which needs to be 2.0 or higher).

That makes sense. I think that's the only proper way to do it.

Also:

> - Mirror support are not in Nix yet, so quite a lot of fetchurl calls fallback to curl.

Can we implement this in Nixpkgs? It should just be some string manipulation and a lookup of mirrors.nix.

> - NIX_CURL_FLAGS will be broken for those calls that do use Nix.

I'm not sure I understand this. I think we will also have to rewrite builders that do use NIX_CURL_FLAGS though: https://github.com/NixOS/nixpkgs/search?q=NIX_CURL_FLAGS

> - nix-build does not show progress of downloads.

I think this is okay for now. nix-build never had good progress support anyway & as long as nix build progress works I'm fine with that.
