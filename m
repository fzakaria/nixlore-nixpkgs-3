From: "kalbasit" <kalbasit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.opti: init at 1.0.3
Date: Fri, 30 Nov 2018 19:33:16 +0000
Message-ID: <51033.rc237977262@nixpkgs.nixlore.dev>
In-Reply-To: <51033.patch.1d5bc1583d41@nixpkgs.nixlore.dev>
References: <51033@nixpkgs.nixlore.dev> <51033.patch.1d5bc1583d41@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51033#discussion_r237977262
X-GitHub-Login: kalbasit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/opti/default.nix b/pkgs/development/ocaml-modules/opti/default.nix
> @@ -0,0 +1,18 @@
> [...]
> +  version = "1.0.3";
> +
> +  src = fetchurl {
> +    url = "https://github.com/magnusjonsson/opti/releases/download/${version}/opti-${version}.tbz";
> +    sha256 = "ed9ba56dc06e9d2b1bf097964cc65ea37db787d4f239c13d0dd74693f5b50a1e";
> +  };
> +
> +  meta = {

if you would write this as `meta = with stdenv.lib; {` then you can remove the `stdenv.lib` from line 14 and 15.
