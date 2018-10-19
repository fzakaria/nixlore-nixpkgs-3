From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MCFM: init at 8.2
Date: Fri, 19 Oct 2018 02:54:58 +0000
Message-ID: <48674.rc226522554@nixpkgs.nixlore.dev>
In-Reply-To: <48674.rc226468734@nixpkgs.nixlore.dev>
References: <48674@nixpkgs.nixlore.dev> <48674.rc226468734@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48674#discussion_r226522554
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/physics/MCFM/default.nix b/pkgs/applications/science/physics/MCFM/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +      --replace "PDFROUTINES = NATIVE" "PDFROUTINES = LHAPDF" \
> +      --replace "LHAPDFLIB   =" "LHAPDFLIB   = ${lhapdf}/lib" \
> +      --replace "-Wl,-rpath=" "-Wl,-rpath,"
> +  '';
> +
> +  buildInputs = [ gfortran ];
> +  buildPhase = ''
> +    ./Install

Good catch.
