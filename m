From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sources: Add explicitSource
Date: Wed, 06 Mar 2019 21:20:38 +0000
Message-ID: <56985.rc263140290@nixpkgs.nixlore.dev>
In-Reply-To: <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
References: <56985@nixpkgs.nixlore.dev> <56985.patch.d3dcd7168343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56985#discussion_r263140290
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -101,4 +101,201 @@ rec {
> [...]
> +  # we have
> +  #
> +  #     isPrefixOfLeafPath [a] == true
> +  #     isPrefixOfLeafPath [x] == false
> +  #     isPrefixOfLeafPath [a b] == true
> +  #     isPrefixOfLeafPath [a b c] == true
> +  #     isPrefixOfLeafPath [a b c x] == true
> +  #     isPrefixOfLeafPath [a d] == false

I don't get this function. Shouldn't `isPrefixOfLeafPath [a d] == true`? Because `isPrefixOfLeafPath [a] == true` and `[a]` is a prefix of `[a d]`.
