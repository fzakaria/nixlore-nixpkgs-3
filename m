From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] marvin: init at 19.1.0
Date: Sat, 12 Jan 2019 13:04:34 +0000
Message-ID: <53839.rc247312350@nixpkgs.nixlore.dev>
In-Reply-To: <53839.patch.6be5e679b188@nixpkgs.nixlore.dev>
References: <53839@nixpkgs.nixlore.dev> <53839.patch.6be5e679b188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53839#discussion_r247312350
X-GitHub-Login: symphorien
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

This does not work in an empty PATH. 
```
 PATH= $buildInputs/bin/mview 
/nix/store/jb299sb3abjqfh4zm7qpkd6ir0jl8jfc-marvin-19.1.0/bin/mview: line 362: basename: No such file or directory
/nix/store/jb299sb3abjqfh4zm7qpkd6ir0jl8jfc-marvin-19.1.0/bin/mview: line 363: dirname: No such file or directory
/nix/store/jb299sb3abjqfh4zm7qpkd6ir0jl8jfc-marvin-19.1.0/bin/mview: line 378: dirname: No such file or directory
/nix/store/jb299sb3abjqfh4zm7qpkd6ir0jl8jfc-marvin-19.1.0/bin/mview: line 379: basename: No such file or directory
No suitable Java Virtual Machine could be found on your system.
The version of the JVM must be at least 1.8.
Please define INSTALL4J_JAVA_HOME to point to a suitable JVM.
```
It would be preferable to wrap these executables with the jre (and coreutils apparently). random example:
https://github.com/NixOS/nixpkgs/blob/b07e1563fe4cafd5e375a5861e42c10e0406b792/pkgs/applications/audio/abcde/default.nix#L38-L43
Or if running a jar is enough:
https://github.com/NixOS/nixpkgs/blob/b07e1563fe4cafd5e375a5861e42c10e0406b792/pkgs/applications/graphics/astah-community/default.nix#L52-L53
