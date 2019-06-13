From: "luispedro" <luispedro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blast: init at 2.10.0
Date: Thu, 13 Jun 2019 11:45:20 +0000
Message-ID: <61430.rc293335815@nixpkgs.nixlore.dev>
In-Reply-To: <61430.rc288456600@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev> <61430.rc288456600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430#discussion_r293335815
X-GitHub-Login: luispedro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/biology/blast/default.nix b/pkgs/applications/science/biology/blast/default.nix
> @@ -0,0 +1,98 @@
> [...]
> +  '';
> +
> +  nativeBuildInputs = [ perl ];
> +
> +  buildInputs = [ coreutils gawk zlib boost bzip2 cpio ];
> +  hardeningDisable = [ "format" ];
> +
> +  patches = [ ./no_slash_bin.patch ];

I replaced the uses of the patch that I could with `substituteInPlace`, but the remaining ones don't seem to lend themselves to doing so.
