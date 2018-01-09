From: "ElvishJerricco" <ElvishJerricco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Added composable version of `filterSource` to `lib`
Date: Tue, 09 Jan 2018 23:59:12 +0000
Message-ID: <33312.rc160558621@nixpkgs.nixlore.dev>
In-Reply-To: <33312.rc159365088@nixpkgs.nixlore.dev>
References: <33312@nixpkgs.nixlore.dev> <33312.rc159365088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33312#discussion_r160558621
X-GitHub-Login: ElvishJerricco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/sources.nix b/lib/sources.nix
> @@ -26,14 +26,32 @@ rec {
> [...]
>    );
>  
> -  cleanSource = builtins.filterSource cleanSourceFilter;
> +  cleanSource = src: cleanSourceWith { filter = cleanSourceFilter; inherit src; };
> +
> +  # Like `builtins.filterSource`, except it will compose with itself,
> +  # allowing you to chain multiple calls together without any
> +  # intermediate copies being put in the nix store.

Done
