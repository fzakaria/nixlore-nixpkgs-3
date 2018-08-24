From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gconf: re-add as a pointer to the removal PR
Date: Fri, 24 Aug 2018 14:11:59 +0000
Message-ID: <45571.rc212641238@nixpkgs.nixlore.dev>
In-Reply-To: <45571.patch.9f0eb759a401@nixpkgs.nixlore.dev>
References: <45571@nixpkgs.nixlore.dev> <45571.patch.9f0eb759a401@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45571#discussion_r212641238
X-GitHub-Login: samueldr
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

Let's keep the error message for the end-user a bit... less opinionated :). I'm sure it **is** a piece of trash, but the message itself would be better suited as something like:

> gconf has been removed, it is deprecated. See https://github.com/NixOS/nixpkgs/pull/43268 for more information.

Couldn't find a solid date for the deprecation. Would have been nice for the message (it is deprecated since 20xx), showing how much of a pile of rot it is.

Additionally, since we're linking to the PR, it may be interesting to review the main body of #43268, not to remove the opinions, but to make it more obvious for the end-user what is the way forward.
