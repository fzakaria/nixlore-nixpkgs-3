From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] srcml: init -> 0.9.5
Date: Mon, 01 May 2017 16:04:20 +0000
Message-ID: <25395.rc114146521@nixpkgs.nixlore.dev>
In-Reply-To: <25395.patch.9379fd54f78c@nixpkgs.nixlore.dev>
References: <25395@nixpkgs.nixlore.dev> <25395.patch.9379fd54f78c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25395#discussion_r114146521
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/version-management/srcml/default.nix b/pkgs/applications/version-management/srcml/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    substituteInPlace CMake/install.cmake --replace /usr/local $out
> +    '';
> +
> +  nativeBuildInputs = [ ];
> +  buildInputs = [ libxml2 libxslt boost cmake libarchive python antlr ];
> +
> +  configurePhase = ''
> +    cmake -DCMAKE_INSTALL_PREFIX=$out .

this should be default, did you try dropping this phase?
