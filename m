From: "bignaux" <bignaux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gscrabble: init at unstable-2019-03-11
Date: Mon, 06 Aug 2018 20:52:18 +0000
Message-ID: <44505.rc208025655@nixpkgs.nixlore.dev>
In-Reply-To: <44505.rc207748391@nixpkgs.nixlore.dev>
References: <44505@nixpkgs.nixlore.dev> <44505.rc207748391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44505#discussion_r208025655
X-GitHub-Login: bignaux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/gscrabble/default.nix b/pkgs/games/gscrabble/default.nix
> @@ -0,0 +1,48 @@
> [...]
> +  makeWrapperArgs = "--prefix PYTHONPATH : $out/share/GScrabble/modules";
> +
> +  meta = with stdenv.lib; {
> +    description = "A crossword puzzle game";
> +    homepage = https://github.com/RaaH/gscrabble/;
> +    license = licenses.gpl2;
> +    platforms = platforms.linux;
> +    maintainers = [ maintainers.ciil ];

yes it's a wip i had already fix that in my tree since yesterday. The question was about to restore the gnome-icon-theme-symbolic , and yes it's a copy paste from the gshogi. I should admit a lot of suggestion here, and i've to split the theme in another bug to have answer about revert of this. Thanks for review.
