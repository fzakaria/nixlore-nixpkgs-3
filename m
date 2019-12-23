From: "pschuprikov" <pschuprikov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blast: init at 2.10.0
Date: Mon, 23 Dec 2019 12:23:47 +0000
Message-ID: <61430.rc360870342@nixpkgs.nixlore.dev>
In-Reply-To: <61430.patch.43f14e6e98bc@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev> <61430.patch.43f14e6e98bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430#discussion_r360870342
X-GitHub-Login: pschuprikov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +  src = fetchurl {
> +    url = "ftp://ftp.ncbi.nlm.nih.gov/blast/executables/blast+/${version}/ncbi-blast-${version}+-src.tar.gz";
> +    sha256 = "0my2rpd1bln05sxnp4c5wk5j5y6yx56vi38pzicjfhh9g8nwr453";
> +  };
> +
> +  sourceRoot = "ncbi-blast-${version}+-src/c++";
> +  
> +  configureFlags = [ "--without-makefile-auto-update" ];

I think `--with-dll` is very much necessary here, otherwise, `$out/bin` gets some four times as huge.
