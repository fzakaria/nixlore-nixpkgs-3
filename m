From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add csfml package
Date: Sat, 23 Dec 2017 07:35:43 +0000
Message-ID: <33000.rc158578304@nixpkgs.nixlore.dev>
In-Reply-To: <33000.patch.0a0921786350@nixpkgs.nixlore.dev>
References: <33000@nixpkgs.nixlore.dev> <33000.patch.0a0921786350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33000#discussion_r158578304
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/csfml/default.nix b/pkgs/development/libraries/csfml/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchurl {
> +    url = "https://github.com/SFML/CSFML/archive/${version}.tar.gz";
> +    sha256 = "4e3d9a03afafbd3a507c39457a7619b68616ec79e870b975e09665e924f9c4c6";
> +  };
> +  #preInstall = "echo 'SFML dir:' '${sfml}'";
> +  buildInputs = [ cmake sfml ];
> +  cmakeFlags = [ "-DCMAKE_MODULE_PATH=${sfml}/share/SFML/cmake/Modules/"
> +                 "-DSFML_INSTALL_PKGCONFIG_FILES=yes"

This variable is not used.
