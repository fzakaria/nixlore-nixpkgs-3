From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dnnl: init at 1.1.2
Date: Mon, 16 Dec 2019 19:14:00 +0000
Message-ID: <74893.rc358414600@nixpkgs.nixlore.dev>
In-Reply-To: <74893.patch.c70302da7080@nixpkgs.nixlore.dev>
References: <74893@nixpkgs.nixlore.dev> <74893.patch.c70302da7080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74893#discussion_r358414600
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/dnnl/default.nix b/pkgs/development/libraries/dnnl/default.nix
> @@ -0,0 +1,56 @@
> +/*
> +  This library can optionally use the MKL package. This is disabled by default
> +  since it has a proprietary license; to enable it, add the following config
> +  variable in an overlay:
> +
> +  self: super: {
> +    mklSupport = true;

I don't think we should encourage setting non-derivation top-level attributes. It is convenient though because `callPackage` picks it up. Not sure what would be better but would achieve the same.
