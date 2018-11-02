From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osmium-tool: init at 1.9.1 incl. dependencies
Date: Fri, 02 Nov 2018 22:58:00 +0000
Message-ID: <49429.rc230529493@nixpkgs.nixlore.dev>
In-Reply-To: <49429.rc230500859@nixpkgs.nixlore.dev>
References: <49429@nixpkgs.nixlore.dev> <49429.rc230500859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49429#discussion_r230529493
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libosmium/default.nix b/pkgs/development/libraries/libosmium/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ protozero zlib bzip2 expat boost ];
> +
> +
> +  meta = with stdenv.lib; {
> +    description = "Fast and flexible C++ library for working with OpenStreetMap data";
> +    homepage = "https://osmcode.org/libosmium/";
> +    licence = licences.boost;

Feel free to squash it into the existing commit. I'd prefer we end up with just the four, one for each application and the maintainer addition. :)
