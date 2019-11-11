From: "Baughn" <Baughn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] factorio: update all versions
Date: Mon, 11 Nov 2019 18:40:36 +0000
Message-ID: <73165.rc344852230@nixpkgs.nixlore.dev>
In-Reply-To: <73165.patch.6fad697f96ab@nixpkgs.nixlore.dev>
References: <73165@nixpkgs.nixlore.dev> <73165.patch.6fad697f96ab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73165#discussion_r344852230
X-GitHub-Login: Baughn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/factorio/default.nix b/pkgs/games/factorio/default.nix
> @@ -175,10 +175,11 @@ let
> [...]
>      demo = base // {
>  
> -      buildInputs = [ makeWrapper ];
> +      buildInputs = [ makeWrapper libpulseaudio ];
>  
>        libPath = stdenv.lib.makeLibraryPath [
>          alsaLib
> +        libpulseaudio

This addition probably means 17.x won't also need alsaLib. Can you check that, and if it's true, add a TODO to remove it when stable is updated?
