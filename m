From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvin: init at 19.1.0
Date: Sat, 12 Jan 2019 14:10:42 +0000
Message-ID: <53839.rc247313920@nixpkgs.nixlore.dev>
In-Reply-To: <53839.rc247312419@nixpkgs.nixlore.dev>
References: <53839@nixpkgs.nixlore.dev> <53839.rc247312419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53839#discussion_r247313920
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/marvin/default.nix b/pkgs/applications/science/chemistry/marvin/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +in stdenv.mkDerivation {
> +  inherit version;
> +  inherit pname;
> +  inherit src;
> +  buildInputs = [ dpkg makeWrapper ];
> +  unpackPhase = ''
> +    mkdir pkg/opt -p
> +    dpkg-deb -x $src pkg/opt

Thanks, done in 1e14e08.
