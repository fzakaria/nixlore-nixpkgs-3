From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ike: fix broken build
Date: Thu, 12 Sep 2019 22:51:59 +0000
Message-ID: <68611.rc323980746@nixpkgs.nixlore.dev>
In-Reply-To: <68611.rc323969935@nixpkgs.nixlore.dev>
References: <68611@nixpkgs.nixlore.dev> <68611.rc323969935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68611#discussion_r323980746
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/ike/default.nix b/pkgs/applications/networking/ike/default.nix
> @@ -8,14 +8,24 @@
> [...]
>      sha256 = "0fhyr2psd93b0zf7yfb72q3nqnh65mymgq5jpjcsj9jv5kfr6l8y";
>    };
>  
> -  buildInputs = [ cmake openssl libedit flex bison qt4 makeWrapper nettools iproute ];
> +  patches = [
> +    # required for openssl 1.1.x compatibility
> +    (fetchpatch {
> +      url = "https://aur.archlinux.org/cgit/aur.git/plain/openssl-1.1.0.patch?h=ike";

Thanks @worldofpeace! I'll have to take a look into arch patch urls as I'm not familiar.
