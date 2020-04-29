From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: make python an optional dependency
Date: Wed, 29 Apr 2020 18:55:39 +0000
Message-ID: <86316.rc417539781@nixpkgs.nixlore.dev>
In-Reply-To: <86316.rc417509666@nixpkgs.nixlore.dev>
References: <86316@nixpkgs.nixlore.dev> <86316.rc417509666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86316#discussion_r417539781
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

infinisil brings up a good point. One option is that when you make the PR you remove the `? null` and group `python3` with the other arguments, but leave the rest in place, and use `python3.pkgs.sphinx`. The other is just to ignore that, since one is a build time dependency on Python and the other is a run time dependency on Python so it is not crucial to keep them the same. It may even be advantageous for them not to be forced to be the same if one wants to use a different interpreter for each.
