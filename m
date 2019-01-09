From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Wed, 09 Jan 2019 17:20:48 +0000
Message-ID: <53695.rc246468788@nixpkgs.nixlore.dev>
In-Reply-To: <53695.patch.b25095bcda9a@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.patch.b25095bcda9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r246468788
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
> @@ -49,6 +50,16 @@ in stdenv.mkDerivation rec {
> [...]
>    ];
>  
> +  postInstall = ''
> +    # Check that our expected RequiredComponents match the stock session files, but then don't install them.
> +    # They can be installed using gnome-flashback-session.
> +    grep '${requiredComponents "metacity"}' $out/share/gnome-session/sessions/gnome-flashback-metacity.session || (echo "RequiredComponents have changed, please update gnome-flashback/default.nix."; false)
> +
> +    rm -r $out/share/gnome-session

If we want to go this route, we can remove `fix-paths.patch`.
