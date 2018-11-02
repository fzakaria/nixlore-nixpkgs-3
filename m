From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osmium-tool: init at 1.9.1 incl. dependencies
Date: Fri, 02 Nov 2018 20:37:55 +0000
Message-ID: <49429.rc230501362@nixpkgs.nixlore.dev>
In-Reply-To: <49429.rc230500859@nixpkgs.nixlore.dev>
References: <49429@nixpkgs.nixlore.dev> <49429.rc230500859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49429#discussion_r230501362
X-GitHub-Login: das-g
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

Should I fix this in a new commit, or &mdash; as this was never a valid meta attributes set &mdash; rewrite the commit that introduced the typo?
