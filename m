From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] libgit2: 0.25.1 -> 0.26.0
Date: Thu, 02 Nov 2017 13:17:28 +0000
Message-ID: <31119.rc148528795@nixpkgs.nixlore.dev>
In-Reply-To: <31119.patch.ce1b0c05a52f@nixpkgs.nixlore.dev>
References: <31119@nixpkgs.nixlore.dev> <31119.patch.ce1b0c05a52f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/31119#discussion_r148528795
X-GitHub-Login: wizeman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/git2/default.nix b/pkgs/development/libraries/git2/default.nix
> @@ -23,13 +24,16 @@ stdenv.mkDerivation (rec {
> [...]
> +
> +  meta = with stdenv.lib; {
>      description = "The Git linkable library";
>      homepage = https://libgit2.github.com/;
> -    license = stdenv.lib.licenses.gpl2;
> -    platforms = with stdenv.lib.platforms; all;
> +    license = licenses.gpl2;
> +    platforms = with platforms; all;

Perhaps `platforms = platforms.all` would be simpler?
