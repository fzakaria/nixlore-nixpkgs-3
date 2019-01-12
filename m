From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvin: init at 19.1.0
Date: Sat, 12 Jan 2019 17:43:06 +0000
Message-ID: <53839.rc247319944@nixpkgs.nixlore.dev>
In-Reply-To: <53839.rc247312350@nixpkgs.nixlore.dev>
References: <53839@nixpkgs.nixlore.dev> <53839.rc247312350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53839#discussion_r247319944
X-GitHub-Login: fusion809
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/chemistry/marvin/default.nix b/pkgs/applications/science/chemistry/marvin/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  '';
> +  installPhase = ''
> +    cp -r pkg/* $out
> +    mkdir $out/share/applications -p
> +    mkdir $out/share/pixmaps
> +    mkdir $out/bin
> +    ln -sf $out/opt/chemaxon/marvinsuite/bin/msketch $out/bin/msketch
> +    ln -sf $out/opt/chemaxon/marvinsuite/bin/mview $out/bin/mview

Replacing `makeBinPath` with `stdenv.lib.makeBinPath` makes the build fail, with the error:

```bash
error: undefined variable 'coreutils' at /data/GitHub/mine/packaging/nixpkgs.marvin-pr/pkgs/applications/science/chemistry/marvin/default.nix:21:142
```

Sorry, I'm sure these are real stupid concerns, but I'm a beginner and I do not know why this is happening.
