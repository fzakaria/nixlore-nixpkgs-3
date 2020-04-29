From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fish: make python an optional dependency
Date: Wed, 29 Apr 2020 18:04:09 +0000
Message-ID: <86316.rc417509666@nixpkgs.nixlore.dev>
In-Reply-To: <86316.patch.5bf83791297b@nixpkgs.nixlore.dev>
References: <86316@nixpkgs.nixlore.dev> <86316.patch.5bf83791297b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86316#discussion_r417509666
X-GitHub-Login: cole-h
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

Would this prevent adding `python3.pkgs.sphinx` to `nativeBuildInputs`? I was planning on (sometime in the future) adding that in order to be able to `fetchFromGitHub` and build the docs ourselves, rather than relying on them being present in the published tarball.
