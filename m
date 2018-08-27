From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] herbstluftwm: 0.7.0 -> 0.7.1
Date: Mon, 27 Aug 2018 10:57:20 +0000
Message-ID: <45669.rc212938023@nixpkgs.nixlore.dev>
In-Reply-To: <45669.patch.e13f0e9e9081@nixpkgs.nixlore.dev>
References: <45669@nixpkgs.nixlore.dev> <45669.patch.e13f0e9e9081@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45669#discussion_r212938023
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/window-managers/herbstluftwm/default.nix b/pkgs/applications/window-managers/herbstluftwm/default.nix
> @@ -1,18 +1,19 @@
> [...]
>  
>    patchPhase = ''
>      substituteInPlace config.mk \
>        --replace "/usr/local" "$out" \
>        --replace "/etc" "$out/etc" \
> -      --replace "/zsh/functions/Completion/X" "/zsh/site-functions"
> +      --replace "/zsh/functions/Completion/X" "/zsh/site-functions" \
> +      --replace "/usr/share" "\$(PREFIX)/share"

Even though it may not be a priority for them, can you still file an upstream issue for the inconsistent usage of `PREFIX`?
