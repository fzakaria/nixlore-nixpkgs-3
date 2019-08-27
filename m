From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] appstream-glib: clean up dependencies
Date: Tue, 27 Aug 2019 20:21:59 +0000
Message-ID: <67584.rc318279115@nixpkgs.nixlore.dev>
In-Reply-To: <67584.patch.ca15e26d4d85@nixpkgs.nixlore.dev>
References: <67584@nixpkgs.nixlore.dev> <67584.patch.ca15e26d4d85@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67584#discussion_r318279115
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/appstream-glib/default.nix b/pkgs/development/libraries/appstream-glib/default.nix
> @@ -12,25 +31,47 @@ stdenv.mkDerivation rec {
> [...]
> -  propagatedBuildInputs = [ gtk3 ];
>  
>    patches = [
> -    (substituteAll {
> -      src = ./paths.patch;
> -      pngquant = "${pngquant}/bin/pngquant";
> -    })
> +    (

I kinda dislike the the style nixpkgs-fmt uses for this. Before it looks more compact.
No need to change it though if you disagree.
