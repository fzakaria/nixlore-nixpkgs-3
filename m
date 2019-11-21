From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bs-platform: init at 6.2.1
Date: Thu, 21 Nov 2019 07:22:47 +0000
Message-ID: <73570.rc348926709@nixpkgs.nixlore.dev>
In-Reply-To: <73570.rc347147762@nixpkgs.nixlore.dev>
References: <73570@nixpkgs.nixlore.dev> <73570.rc347147762@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73570#discussion_r348926709
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/bs-platform/bs-platform-62.nix b/pkgs/development/compilers/bs-platform/bs-platform-62.nix
> @@ -0,0 +1,55 @@
> [...]
> +  inherit src version;
> +  name = "bs-platform-${version}";
> +  BS_RELEASE_BUILD = "true";
> +  buildInputs = [ ocaml oPkgs.cppo oPkgs.camlp4 ninja nodejs python35 ];
> +  buildPhase = ''
> +    mkdir -p $out
> +    cp -rf jscomp lib scripts vendor odoc_gen $out
> +    cp -r bsconfig.json package.json $out

right! agree :+1:
