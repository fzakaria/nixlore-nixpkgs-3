From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lilyterm-git: init at 2017-01-06
Date: Tue, 07 Mar 2017 04:11:13 +0000
Message-ID: <23327.rc104585104@nixpkgs.nixlore.dev>
In-Reply-To: <23327.patch.b131ce283083@nixpkgs.nixlore.dev>
References: <23327@nixpkgs.nixlore.dev> <23327.patch.b131ce283083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23327#discussion_r104585104
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/lilyterm/default.nix b/pkgs/applications/misc/lilyterm/default.nix
> @@ -1,17 +1,39 @@
> [...]
>  , pkgconfig
>  , autoconf, automake, intltool, gettext
> -, gtk, vte }:
> +, gtk, vte
>  
> -stdenv.mkDerivation rec {
> +# "stable" or "git"
> +, flavour ? "stable"

About that line normally I would put the option description in the same line, after the parameter itself (except if it was something more elaborate). 
It is more natural to read that way: `flavour ? "stable" # options: git, stable`
