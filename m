From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv-generic: add meta attribute checking
Date: Mon, 01 May 2017 17:32:22 +0000
Message-ID: <25304.c298381674@nixpkgs.nixlore.dev>
In-Reply-To: <25304@nixpkgs.nixlore.dev>
References: <25304@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25304#issuecomment-298381674
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oh, you mean developers would need to set an environment variable when developing? That feels like defaulting it to off, which I didn't want.

I was hoping for something a bit like `IN_NIX_SHELL` that would let me distinguish between `nix-build` and `nix-env`.

My issue is just that the people who are typoing all their meta tags (often in consistently bad ways, like `website`, `home`, etc.) today probably aren't following our PRs that closely and won't know that I've added this feature. So the people who need it the most won't know that they need it.
