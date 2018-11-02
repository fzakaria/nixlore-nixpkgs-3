From: "srhb" <srhb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] osmium-tool: init at 1.9.1 incl. dependencies
Date: Fri, 02 Nov 2018 10:00:30 +0000
Message-ID: <49429.rc230321513@nixpkgs.nixlore.dev>
In-Reply-To: <49429.patch.295cae7f1c8a@nixpkgs.nixlore.dev>
References: <49429@nixpkgs.nixlore.dev> <49429.patch.295cae7f1c8a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49429#discussion_r230321513
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/osmium-tool/default.nix b/pkgs/applications/misc/osmium-tool/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  nativeBuildInputs = [ cmake ];
> +  buildInputs = [ libosmium protozero boost bzip2 zlib expat ];
> +
> +  meta = {
> +    description = "Multipurpose command line tool for working with OpenStreetMap data based on the Osmium library";
> +    homepage = "https://osmcode.org/osmium-tool/";
> +    license = with stdenv.lib.licenses; [ gpl3 mit bsd3 ];
> +    maintainers = with stdenv.maintainers; [ das-g ];

`stdenv.lib.maintainers`
