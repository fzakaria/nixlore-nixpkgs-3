From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] google-music-scripts: init at 3.0.0
Date: Fri, 11 Jan 2019 00:25:27 +0000
Message-ID: <53782.rc246969565@nixpkgs.nixlore.dev>
In-Reply-To: <53782.patch.a323466604fc@nixpkgs.nixlore.dev>
References: <53782@nixpkgs.nixlore.dev> <53782.patch.a323466604fc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53782#discussion_r246969565
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/google-music/default.nix b/pkgs/development/python-modules/google-music/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +, requests_oauthlib
> +, tenacity
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "google-music";
> +  version = "2.1.0";
> +

Needs `disabled` for constrained python interpreter versions https://github.com/thebigmunch/google-music/blob/90e030347d3a6a492bcd6eaf119cbbb22e900d21/pyproject.toml#L20
