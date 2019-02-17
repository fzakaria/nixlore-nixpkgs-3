From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gitkraken: 4.2.1 -> 4.2.2 & fix missing gsettings schemas
Date: Sun, 17 Feb 2019 15:40:55 +0000
Message-ID: <55308.rc257510286@nixpkgs.nixlore.dev>
In-Reply-To: <55308.patch.7022210b3121@nixpkgs.nixlore.dev>
References: <55308@nixpkgs.nixlore.dev> <55308.patch.7022210b3121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55308#discussion_r257510286
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/gitkraken/default.nix b/pkgs/applications/version-management/gitkraken/default.nix
> @@ -85,10 +85,14 @@ stdenv.mkDerivation rec {
> [...]
> +
>      ln -s $out/share/gitkraken/gitkraken $out/bin/gitkraken
> +    # makeWrapper $out/share/gitkraken/gitkraken $out/bin/gitkraken \
> +    #   --prefix XDG_DATA_DIRS : $GSETTINGS_SCHEMAS_PATH
>    '';
>  
>    postFixup = ''
> +    wrapGAppsHook

You won't need to do this.
