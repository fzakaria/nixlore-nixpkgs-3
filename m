From: "nbp" <nbp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] lib/modules: Add function to create option alias that respects priority
Date: Sat, 05 Jan 2019 20:21:08 +0000
Message-ID: <53397.rc245487537@nixpkgs.nixlore.dev>
In-Reply-To: <53397.patch.7314d885a154@nixpkgs.nixlore.dev>
References: <53397@nixpkgs.nixlore.dev> <53397.patch.7314d885a154@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53397#discussion_r245487537
X-GitHub-Login: nbp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/tests/modules.sh b/lib/tests/modules.sh
> @@ -149,6 +149,9 @@ checkConfigOutput "1 2 3 4 5 6 7 8 9 10" config.result ./loaOf-with-long-list.ni
>  # Check loaOf with many merges of lists.
>  checkConfigOutput "1 2 3 4 5 6 7 8 9 10" config.result ./loaOf-with-many-list-merges.nix
>  
> +# Check mkAliasOptionModuleWithPriority.
> +checkConfigOutput "true" config.enable ./alias-with-priority.nix

Only checking for `enable = true;` might also give the same result if the priority is ignored or if the alias is not forwarding definitions.

Add another test case where `enable` is set but where `enableAlias` value override the `enable` value.
