From: "fusion809" <fusion809@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvin: init at 19.1.0
Date: Sat, 12 Jan 2019 13:27:17 +0000
Message-ID: <53839.rc247312837@nixpkgs.nixlore.dev>
In-Reply-To: <53839.rc247312350@nixpkgs.nixlore.dev>
References: <53839@nixpkgs.nixlore.dev> <53839.rc247312350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53839#discussion_r247312837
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

Thanks, although I must admit I'm a Nix beginner and Marvin has a whole directory of Java .jar files it uses, so your second suggestion (which I am able to follow) may not be applicable. Here's the contents of opt/chemaxon/marvinsuite: https://gist.github.com/78dcbe723995f9ab858f85db599c52f6. msketch has these contents: https://paste2.org/kEd9zFtL. It seems to be a shell wrapper in itself.
