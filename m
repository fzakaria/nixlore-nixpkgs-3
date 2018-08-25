From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gconf: re-add as a pointer to the removal PR
Date: Sat, 25 Aug 2018 18:08:33 +0000
Message-ID: <45571.rc212805021@nixpkgs.nixlore.dev>
In-Reply-To: <45571.rc212641238@nixpkgs.nixlore.dev>
References: <45571@nixpkgs.nixlore.dev> <45571.rc212641238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45571#discussion_r212805021
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
> @@ -399,6 +399,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    gnome-packagekit = callPackage ./misc/gnome-packagekit { };
>  
> +  # TODO: remove this after 18.09 has forked off
> +  gconf = throw "gconf has been removed because it’s a pile of trash, see https://github.com/NixOS/nixpkgs/pull/43268";

I'm :-1: on the "pile of trash" note. We may have users who _like_ gconf, or even _authored_ gconf. Being so judgemental gains us nothing risks hurting the feelings of our users, or being extra-annoying when they have to change their system configuration to keep up with NixOS.

What _would_ be useful here is a "what do I do now?" message about how to change their now-broken system in to a working-like-I-want system.
