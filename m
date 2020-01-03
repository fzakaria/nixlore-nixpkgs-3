From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] blast: init at 2.10.0
Date: Fri, 03 Jan 2020 20:16:37 +0000
Message-ID: <61430.rc362946743@nixpkgs.nixlore.dev>
In-Reply-To: <61430.patch.43f14e6e98bc@nixpkgs.nixlore.dev>
References: <61430@nixpkgs.nixlore.dev> <61430.patch.43f14e6e98bc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61430#discussion_r362946743
X-GitHub-Login: markuskowa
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

 The `patchShebangs` fixes should not be necessary if you add `perl` also to `buildInputs`. For the shell script it should work out of the box.
