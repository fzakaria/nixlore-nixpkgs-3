From: "iedame" <iedame@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] portmod: 2.9.2 -> 2.9.3, modernize
Date: Thu, 31 Dec 2026 08:29:23 +0000
Message-ID: <608937.rc5107451586@nixpkgs.nixlore.dev>
In-Reply-To: <608937.patch.6a84ede625fa@nixpkgs.nixlore.dev>
References: <608937@nixpkgs.nixlore.dev> <608937.patch.6a84ede625fa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608937#discussion_r5107451586
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231082923.WjNqRyxWnzLUhpXQ7m1-D213GwdIndPlWdqN_PQ4J7U@z>

> diff --git a/pkgs/by-name/po/portmod/package.nix b/pkgs/by-name/po/portmod/package.nix
> @@ -1,159 +1,167 @@
> [...]
> +    "${openmw}/share/openmw/resources/version"
> +  ];
> 
> -  preCheck = ''
> -    cp ${portmod-rust}/lib/libportmod${stdenv.hostPlatform.extensions.sharedLibrary} portmodlib/portmod.so
> -    export HOME=$(mktemp -d)
> -  '';
> +  pyproject = true;

small nit: `pyproject = true;` usually goes near the top, by version
