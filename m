From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] QGIS: 2.18.17 -> 3.0.1 plus required libs
Date: Fri, 30 Mar 2018 07:38:57 +0000
Message-ID: <38022.rc178247120@nixpkgs.nixlore.dev>
In-Reply-To: <38022.patch.73ca16cedacd@nixpkgs.nixlore.dev>
References: <38022@nixpkgs.nixlore.dev> <38022.patch.73ca16cedacd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38022#discussion_r178247120
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/gis/qgis/wrapped.nix b/pkgs/applications/gis/qgis/wrapped.nix
> @@ -0,0 +1,43 @@
> [...]
> +
> +    buildPythonPath "$pythonInputs"
> +
> +    wrapProgram $out/bin/qgis \
> +      --prefix PATH : $program_PATH \
> +      --set PYTHONPATH $program_PYTHONPATH
> +
> +    # desktop link

The following seems irrelevant for the wrapper and thus better placed in the original derivation. Or am I missing something?
