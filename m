From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blast: init at 2.10.0
Date: Mon, 06 Jan 2020 06:47:58 +0000
Message-ID: <61430.rc363175648@nixpkgs.nixlore.dev>
In-Reply-To: <61430.rc362946743@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev> <61430.rc362946743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430#discussion_r363175648
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
> @@ -0,0 +1,105 @@
> [...]
> +
> +  buildInputs = [ coreutils gawk zlib bzip2 cpio ]
> +    ++ lib.optionals stdenv.isDarwin [ ApplicationServices ];
> +  hardeningDisable = [ "format" ];
> +
> +  patches = [ ./no_slash_bin.patch ];
> +
> +  postInstall = ''

Thanks
