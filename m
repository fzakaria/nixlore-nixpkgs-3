From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome-boxes: fix USB redirection (#39129)
Date: Thu, 19 Apr 2018 05:35:41 +0000
Message-ID: <39133.rc182637291@nixpkgs.nixlore.dev>
In-Reply-To: <39133.patch.060c77540ddf@nixpkgs.nixlore.dev>
References: <39133@nixpkgs.nixlore.dev> <39133.patch.060c77540ddf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39133#discussion_r182637291
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/apps/gnome-boxes/default.nix b/pkgs/desktops/gnome-3/apps/gnome-boxes/default.nix
> @@ -24,6 +24,8 @@ in stdenv.mkDerivation rec {
>      meson ninja vala pkgconfig gettext itstool wrapGAppsHook gobjectIntrospection desktop-file-utils
>    ];
>  
> +  propagatedUserEnvPkgs = [ spice-gtk ];

Could you add a comment mentioning that it is needed for installing the polkit rules
