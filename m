From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] acme-client: 0.1.16 -> 0.2.4
Date: Sat, 02 Nov 2019 13:45:18 +0000
Message-ID: <71853.rc341811662@nixpkgs.nixlore.dev>
In-Reply-To: <71853.patch.e276c24db51b@nixpkgs.nixlore.dev>
References: <71853@nixpkgs.nixlore.dev> <71853.patch.e276c24db51b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71853#discussion_r341811662
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/acme-client/default.nix b/pkgs/tools/networking/acme-client/default.nix
> @@ -12,24 +15,27 @@ with stdenv.lib;
> [...]
> +    sha256 = "1yq2lkrnjwjs0h9mijqysnjmr7kp4zcq1f4cxr9n1db7pw8446xb";
>    };
>  
> -  buildInputs = [ libbsd libressl pkgconfig ]
> +  buildInputs = [ autoconf automake bison libbsd libressl pkgconfig ]
>      ++ optional stdenv.isDarwin apple_sdk.sdk;
>  
>    CFLAGS = "-DDEFAULT_CA_FILE='\"${defaultCaFile}\"'";

We [hardcode the path to cacert CA bundle](https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/libraries/libressl/default.nix#L40) in our LibreSSL package and it seems `DEFAULT_CA_FILE` is now ignored.
So I think this line (and `cacert` input) are not doing anything and could be removed.
