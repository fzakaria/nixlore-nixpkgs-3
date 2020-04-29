From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: make python an optional dependency
Date: Wed, 29 Apr 2020 18:22:19 +0000
Message-ID: <86316.rc417520218@nixpkgs.nixlore.dev>
In-Reply-To: <86316.rc417509666@nixpkgs.nixlore.dev>
References: <86316@nixpkgs.nixlore.dev> <86316.rc417509666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86316#discussion_r417520218
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/shells/fish/default.nix b/pkgs/shells/fish/default.nix
> @@ -13,9 +13,11 @@
>  , pcre2
>  , gettext
>  , ncurses
> -, python3
>  , cmake
>  
> +, usePython ? true # used for autocompletion generation from manpages and browser config editing
> +, python3 ? null

I think `python3Packages.sphinx` may be the appropriate thing to use then?
