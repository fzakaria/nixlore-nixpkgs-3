From: "anmonteiro" <anmonteiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: make OpenSSL 1.1 compile
Date: Sun, 12 Jan 2020 17:39:16 +0000
Message-ID: <77542.rc365599127@nixpkgs.nixlore.dev>
In-Reply-To: <77542.rc365567574@nixpkgs.nixlore.dev>
References: <77542@nixpkgs.nixlore.dev> <77542.rc365567574@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77542#discussion_r365599127
X-GitHub-Login: anmonteiro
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

Hey @FRidh, thanks for your review. That does make sense, as with all the other derivations.

I (obviously) missed that when porting over from my own overlay. Just pushed a new commit that moves the static configuration to the openssl derivation.
