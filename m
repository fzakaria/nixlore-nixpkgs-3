From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnuradio-osmosdr: 0.1.4 -> 4d83c60, Added support for Soapysdr
Date: Fri, 18 Jan 2019 09:43:18 +0000
Message-ID: <53646.rc248979788@nixpkgs.nixlore.dev>
In-Reply-To: <53646.patch.63b0e31fd398@nixpkgs.nixlore.dev>
References: <53646@nixpkgs.nixlore.dev> <53646.patch.63b0e31fd398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53646#discussion_r248979788
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/gnuradio/osmosdr.nix b/pkgs/applications/misc/gnuradio/osmosdr.nix
> @@ -1,23 +1,30 @@
> [...]
> +    sha256 = "1d5nb47506qry52bg4cn02d3l4lwxwz44g2fz1ph0q93c7892j60";
>    };
>  
>    nativeBuildInputs = [ pkgconfig ];
>    buildInputs = [
> -    cmake boost gnuradio rtl-sdr uhd makeWrapper hackrf airspy
> +    cmake makeWrapper boost
> +    airspy gnuradio hackrf rtl-sdr soapysdr-with-plugins uhd

`soapysdr-with-plugins` needs to be conditional for linux otherwise gnuradio won't build on darwin anymore.
