From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] zstd: add static option
Date: Sun, 03 Nov 2019 17:23:41 +0000
Message-ID: <72069.rc341862782@nixpkgs.nixlore.dev>
In-Reply-To: <72069.patch.60041df69ce1@nixpkgs.nixlore.dev>
References: <72069@nixpkgs.nixlore.dev> <72069.patch.60041df69ce1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72069#discussion_r341862782
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zstd/default.nix b/pkgs/tools/compression/zstd/default.nix
> @@ -59,4 +60,15 @@ stdenv.mkDerivation rec {
>      platforms = platforms.unix;
>      maintainers = with maintainers; [ orivej ];
>    };
> -}
> +} // stdenv.lib.optionalAttrs static {
> +  nativeBuildInputs = [ cmake ];

It would be good if we can use cmake on non-static as well.
