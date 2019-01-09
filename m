From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Wed, 09 Jan 2019 23:25:12 +0000
Message-ID: <53695.rc246584753@nixpkgs.nixlore.dev>
In-Reply-To: <53695.patch.b25095bcda9a@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.patch.b25095bcda9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r246584753
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/default.nix b/pkgs/desktops/gnome-3/default.nix
> @@ -332,6 +332,8 @@ lib.makeScope pkgs.newScope (self: with self; {
>  
>    gnome-flashback = callPackage ./misc/gnome-flashback { };
>  
> +  gnome-flashback-session = callPackage ./misc/gnome-flashback-session { };

Yeah, after giving it a thought, I guess `passthru.mkSessionForWm` would make more sense. After all, the package sets are supposed to contain packages, not functions.

I would include here `gnome-flashback-metacity-session` and maybe `gnome-flashback-xmonad-session`, though.
