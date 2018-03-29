From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Thu, 29 Mar 2018 08:24:42 +0000
Message-ID: <38022.rc177984276@nixpkgs.nixlore.dev>
In-Reply-To: <38022.patch.73ca16cedacd@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev> <38022.patch.73ca16cedacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r177984276
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/wrapped.nix b/pkgs/applications/gis/qgis/wrapped.nix
> @@ -0,0 +1,44 @@
> [...]
> +    unpackPhase
> +
> +    buildPythonPath "$pythonInputs"
> +
> +    wrapProgram $out/bin/qgis \
> +      --prefix PATH : $program_PATH \
> +      --prefix PYTHONPATH : $program_PYTHONPATH \
> +      --prefix LD_LIBRARY_PATH : ${stdenv.lib.makeLibraryPath [ openssl ]}

this should be patched instead.
