From: "Avaq" <Avaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] twa: init at 1.3.1
Date: Fri, 21 Sep 2018 11:53:55 +0000
Message-ID: <47112.rc219471710@nixpkgs.nixlore.dev>
In-Reply-To: <47112.patch.6539722622f8@nixpkgs.nixlore.dev>
References: <47112@nixpkgs.nixlore.dev> <47112.patch.6539722622f8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/47112#discussion_r219471710
X-GitHub-Login: Avaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/twa/default.nix b/pkgs/tools/networking/twa/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +stdenv.mkDerivation rec {
> +  name = "twa-${version}";
> +  version = "1.3.1";
> +
> +  src = fetchFromGitHub {
> +    owner = "trailofbits";
> +    repo = "twa";
> +    rev = "${version}";

I think this could just be `version`, rather than with the interpolation. I copied this from another package definition, though, so I left it in case it's convention.
