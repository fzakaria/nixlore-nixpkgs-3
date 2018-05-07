From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] lib/strings.nix: fixes & additions
Date: Mon, 07 May 2018 02:19:31 +0000
Message-ID: <40048.rc186314915@nixpkgs.nixlore.dev>
In-Reply-To: <40048.rc186305646@nixpkgs.nixlore.dev>
References: <40048@nixpkgs.nixlore.dev> <40048.rc186305646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40048#discussion_r186314915
X-GitHub-Login: jtojnar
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

> Do packages come with /etc/xdg files though?

e.g polkit_gnome

> For this to make sense we would definitely need to define the xdg output. The idea was to put all of the FreeDesktop standardized directories there are like ```/share/applications```, ```/share/icons```, ```/share/mime```, and ```/share/menus``` in one place.

If we modify the setup hooks and everything (we rely on `environment.pathsToLink` to get these to the environment), sure. Icons should probably stay, since they are often used by the app itself.
