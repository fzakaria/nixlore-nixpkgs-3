From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Moe: init at 1.9
Date: Sat, 09 Sep 2017 12:46:40 +0000
Message-ID: <29114.rc137925738@nixpkgs.nixlore.dev>
In-Reply-To: <29114.rc137911160@nixpkgs.nixlore.dev>
References: <29114@nixpkgs.nixlore.dev> <29114.rc137911160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29114#discussion_r137925738
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/editors/moe/default.nix b/pkgs/applications/editors/moe/default.nix
> @@ -0,0 +1,36 @@
> +{ stdenv, fetchurl
> +, lzip, ncurses
> +}:
> +
> +with stdenv.lib;
> +stdenv.mkDerivation rec{

`rec` is reserved word. It is really necessary?

Maybe in a short future we would need to standardize the nix(pkgs) programming style.

P.S.: as a curiousity, I ran the commands above:

- 0 space:  `git grep 'rec{' | wc -l` => 40
- 1 space: `git grep 'rec {' | wc -l` => 10111
