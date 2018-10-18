From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] MCFM: init at 8.2
Date: Thu, 18 Oct 2018 21:16:38 +0000
Message-ID: <48674.rc226468734@nixpkgs.nixlore.dev>
In-Reply-To: <48674.patch.493944f1a6cc@nixpkgs.nixlore.dev>
References: <48674@nixpkgs.nixlore.dev> <48674.patch.493944f1a6cc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48674#discussion_r226468734
X-GitHub-Login: jtojnar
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

Try moving `./Install` to `preBuild` section and letting the default build phase do its work – overriding the sections is discouraged since they do a lot of extra things that are often omitted.
