From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ike: fix broken build
Date: Thu, 12 Sep 2019 22:10:56 +0000
Message-ID: <68611.rc323969935@nixpkgs.nixlore.dev>
In-Reply-To: <68611.patch.beeaf5a5b130@nixpkgs.nixlore.dev>
References: <68611@nixpkgs.nixlore.dev> <68611.patch.beeaf5a5b130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68611#discussion_r323969935
X-GitHub-Login: worldofpeace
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

This isn't a pinned url so it's likely it will 404 in the future

```suggestion
      name = "openssl-1.1.0.patch";
      url = "https://aur.archlinux.org/cgit/aur.git/plain/openssl-1.1.0.patch?h=ike&id=3a56735ddc26f750df4720f4baba0728bb4cb458";
```

name is so the derivation name is sensible/understandable
