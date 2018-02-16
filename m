From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: init at 2018-02-09
Date: Fri, 16 Feb 2018 00:15:58 +0000
Message-ID: <34840.rc168647609@nixpkgs.nixlore.dev>
In-Reply-To: <34840.patch.97700fe81162@nixpkgs.nixlore.dev>
References: <34840@nixpkgs.nixlore.dev> <34840.patch.97700fe81162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34840#discussion_r168647609
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/uutils-coreutils/default.nix b/pkgs/tools/misc/uutils-coreutils/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +
> +  cargoSha256 = "0qv2wz1bxhm5xhzbic7cqmn8jj8fyap0s18ylia4fbwpmv89nkc5";
> +
> +  makeFlags =
> +    [ "CARGO=${cargo}/bin/cargo" "PREFIX=$(out)" "PROFILE=release" "INSTALLDIR_MAN=$(out)/share/man/man1" ]
> +    ++ lib.optional (prefix != null) [ "PROG_PREFIX=${prefix}" ];
> +
> +  buildInputs = [ cargo cmake sphinx ];

`cmake` should be a native build input
