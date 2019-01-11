From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/gnome3: add GNOME Flashback sessions option
Date: Fri, 11 Jan 2019 19:31:50 +0000
Message-ID: <53695.rc247230544@nixpkgs.nixlore.dev>
In-Reply-To: <53695.patch.b25095bcda9a@nixpkgs.nixlore.dev>
References: <53695@nixpkgs.nixlore.dev> <53695.patch.b25095bcda9a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53695#discussion_r247230544
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix b/pkgs/desktops/gnome-3/misc/gnome-flashback/default.nix
> @@ -80,6 +89,60 @@ in stdenv.mkDerivation rec {
>        packageName = pname;
>        attrPath = "gnome3.${pname}";
>      };
> +
> +    mkSessionForWm = { wmName, wmLabel, wmCommand }: stdenv.mkDerivation {
> +      name = "gnome-flashback-${wmName}";
> +
> +      buildInputs = [ gnome-flashback gnome-panel bash ];

`buildInputs` are not necessary here.
