From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings.nix: fixes & additions
Date: Mon, 07 May 2018 01:20:20 +0000
Message-ID: <40048.rc186310860@nixpkgs.nixlore.dev>
In-Reply-To: <40048.rc186305646@nixpkgs.nixlore.dev>
References: <40048@nixpkgs.nixlore.dev> <40048.rc186305646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40048#discussion_r186310860
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/strings.nix b/lib/strings.nix
> @@ -126,6 +126,18 @@ rec {
>    */
>    makePerlPath = makeSearchPathOutput "lib" "lib/perl5/site_perl";
>  
> +  /* Construct an XDG path. Suitable to use as XDG_DATA_DIRS.
> +  */
> +  makeXdgPath = makeSearchPathOutput "xdg" "share";

That might be a better name. Do packages come with /etc/xdg files though? My understanding is that the user supplies them. For this to make sense we would definitely need to define the xdg output. The idea was to put all of the FreeDesktop standardized directories there are like ```/share/applications```, ```/share/icons```, ```/share/mime```, and ```/share/menus``` in one place.

Anyway the FreeDesktop directories are useful in free systems like Linux but not so useful on my Mac where the ```Applications``` directory is used instead. Having an output for just the XDG stuff would be useful, I think. icons especially can add up in closure size.

https://standards.freedesktop.org/desktop-entry-spec/desktop-entry-spec-latest.html
https://standards.freedesktop.org/menu-spec/menu-spec-latest.html
https://standards.freedesktop.org/icon-theme-spec/icon-theme-spec-latest.html
https://standards.freedesktop.org/shared-mime-info-spec/shared-mime-info-spec-latest.html
