From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] tree-wide: add missing parent icon themes
Date: Tue, 14 Apr 2020 16:13:38 +0000
Message-ID: <85229.rc408261896@nixpkgs.nixlore.dev>
In-Reply-To: <85229.rc408192268@nixpkgs.nixlore.dev>
References: <85229@nixpkgs.nixlore.dev> <85229.rc408192268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85229#discussion_r408261896
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/data/icons/papirus-maia-icon-theme/default.nix b/pkgs/data/icons/papirus-maia-icon-theme/default.nix
> @@ -16,6 +16,12 @@ stdenv.mkDerivation rec {
>      gtk3
>    ];
>  
> +  buildInputs = [
> +    breeze-icons
> +    gnome-icon-theme
> +    papirus-icon-theme

Yeah, I think the inherited themes need to go to `propagatedBuildInputs`. Recently encountered this issue in https://github.com/NixOS/nixpkgs/issues/84983.
