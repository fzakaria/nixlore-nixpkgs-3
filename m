From: "18kimn" <18kimn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: rstudio's wrapper breaks loading of .Rprofile and use of R_USER_PROFILE
Date: Wed, 25 Jan 2023 01:32:16 +0000
Message-ID: <85840.c1402924480@nixpkgs.nixlore.dev>
In-Reply-To: <85840@nixpkgs.nixlore.dev>
References: <85840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/85840#issuecomment-1402924480
X-GitHub-Login: 18kimn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, anyone else who deals with this issue may be able to solve this by setting `R_PROFILE` instead of `R_PROFILE_USER`. Doesn't work for everyone, though

For instance, here's my `flake.nix` for one of my projects:

```

  outputs = { self, nixpkgs, utils } :
    utils.lib.eachDefaultSystem (system:
		let pkgs = import nixpkgs {
			inherit system; 
			overlays = [(self: super: {
					customRstudio = super.rstudioWrapper.override {
						packages = [super.rPackages.renv];
					};
				})
			];};
      in {
        devShell = (pkgs.buildFHSUserEnv {
					name = "renv-compatible nix";
          targetPkgs = pkgs:
            (with pkgs; [
							binutils
							curl.dev
							gcc
							libgit2
							/* Needed for various R dependencies */
							libssh
							libpng
							gdal
							geos
							freetype.dev
							proj.dev
							libxml2.dev
							openssl.dev
							sqlite.dev
							pandoc
							zlib.dev
							unixODBC
							libmysqlclient.dev
							udunits
							pkg-config
							/* Needed for basic R setup */ 
							R
							rPackages.renv
							customRstudio
							]);
							runScript = "bash";
							profile = ''
								export R_PROFILE=${builtins.toString ./.}/.Rprofile
								'';
					}).env;
      });
}

```
