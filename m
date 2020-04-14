From: "romildo" <romildo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/28] tree-wide: add missing parent icon themes
Date: Tue, 14 Apr 2020 14:56:50 +0000
Message-ID: <85229.rc408203787@nixpkgs.nixlore.dev>
In-Reply-To: <85229.rc408192268@nixpkgs.nixlore.dev>
References: <85229@nixpkgs.nixlore.dev> <85229.rc408192268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85229#discussion_r408203787
X-GitHub-Login: romildo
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

No. They get referenced in the installed file `share/icons/Papirus-Adapta-Maia/index.theme` (and others):

```
Inherits=Papirus,breeze,gnome,hicolor
 ```

And it expects just that those themes are installed.
