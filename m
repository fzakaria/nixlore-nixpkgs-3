From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pkgsStatic: make OpenSSL 1.1 compile
Date: Sun, 12 Jan 2020 01:04:47 +0000
Message-ID: <77542.rc365550676@nixpkgs.nixlore.dev>
In-Reply-To: <77542.patch.e15901b240c1@nixpkgs.nixlore.dev>
References: <77542@nixpkgs.nixlore.dev> <77542.patch.e15901b240c1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77542#discussion_r365550676
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/static.nix b/pkgs/top-level/static.nix
> @@ -161,14 +161,11 @@ in {
> [...]
> -    # Don’t use new stdenv for openssl because it doesn’t like the
> -    # --disable-shared flag
> -    stdenv = super.stdenv;
> -  };
> +  openssl = (super.openssl_1_1.override { static = true; }).overrideAttrs (o: {
> +    configureFlags = (removeUnknownConfigureFlags o.configureFlags) ++ [
> +      "no-shared"
> +    ];

Please explain the rationale of the above with comments, otherwise others will just find unexplained magic incantations :)
