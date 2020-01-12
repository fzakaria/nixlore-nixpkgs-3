From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: make OpenSSL 1.1 compile
Date: Sun, 12 Jan 2020 08:58:31 +0000
Message-ID: <77542.rc365567574@nixpkgs.nixlore.dev>
In-Reply-To: <77542.patch.e15901b240c1@nixpkgs.nixlore.dev>
References: <77542@nixpkgs.nixlore.dev> <77542.patch.e15901b240c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77542#discussion_r365567574
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -161,14 +161,15 @@ in {
> [...]
> -  };
> +  openssl = (super.openssl_1_1.override { static = true; }).overrideAttrs (o: {
> +    # OpenSSL doesn't like the `--enable-static` / `--disable-shared` flags.
> +    # Instead, there's a specific `no-shared` configure flag.
> +    # See https://wiki.openssl.org/index.php/Compilation_and_Installation#Configure_Options
> +    # for a comprehensive list.
> +    configureFlags = (removeUnknownConfigureFlags o.configureFlags) ++ [
> +      "no-shared"

could we move this into the openssl expression and add it in case `static == true`
