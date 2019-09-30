From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] gnomeExtensions.drop-down-terminal: init at v24
Date: Mon, 30 Sep 2019 00:28:45 +0000
Message-ID: <69834.rc329379747@nixpkgs.nixlore.dev>
In-Reply-To: <69834.patch.e4e57dc437b6@nixpkgs.nixlore.dev>
References: <69834@nixpkgs.nixlore.dev> <69834.patch.e4e57dc437b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69834#discussion_r329379747
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/extensions/drop-down-terminal/default.nix b/pkgs/desktops/gnome-3/extensions/drop-down-terminal/default.nix
> @@ -15,10 +15,14 @@ stdenv.mkDerivation rec {
> [...]
>      (substituteAll {
> -      src = ./fix_gjs.patch;
> +      src = ./fix_vte_and_gjs_on_extension.patch;
>        vte = vte;
>        gjs = gnome3.gjs;
>      })
> +    (substituteAll {
> +      src = ./fix_vte_on_terminal.patch;

Better to just put everything into the same file tbh.
