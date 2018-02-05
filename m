From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] assaultcube: init at official master branch , rev = "9f537b0876a39d7686e773040469fbb1417de18b"
Date: Mon, 05 Feb 2018 12:56:57 +0000
Message-ID: <34623.rc165964022@nixpkgs.nixlore.dev>
In-Reply-To: <34623.patch.6eee29004195@nixpkgs.nixlore.dev>
References: <34623@nixpkgs.nixlore.dev> <34623.patch.6eee29004195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34623#discussion_r165964022
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/games/assaultcube/default.nix b/pkgs/games/assaultcube/default.nix
> @@ -0,0 +1,80 @@
> [...]
> +  client ? true, server ? true }:
> +
> +with stdenv.lib;
> +
> +stdenv.mkDerivation rec {
> +
> +  # master branch has legacy (1.2.0.2) protocol 1201 and gcc 6 fix.
> +  branch = "master";

Could we have some sort of version attribute here, appended to name? Perhaps just the date of the commit in question.
