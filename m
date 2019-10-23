From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Wed, 23 Oct 2019 10:25:14 +0000
Message-ID: <71291.rc337967409@nixpkgs.nixlore.dev>
In-Reply-To: <71291.rc337845624@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev> <71291.rc337845624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#discussion_r337967409
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/letsencrypt/common.nix b/nixos/tests/common/letsencrypt/common.nix
> @@ -1,12 +1,17 @@
> [...]
>      nodes.letsencrypt.config.networking.primaryIPAddress
>    ];
>  
> +  security.pki.certificateFiles = [ letsencrypt-ca ];
> +
>    nixpkgs.overlays = lib.singleton (self: super: {
> -    cacert = super.cacert.overrideDerivation (drv: {
> +    cacert-le = super.cacert.overrideDerivation (drv: {

@aszlig I agree in principle but as far as I understood pebble's code, you can't provide a CA to be used to issue certificates but rather pebble seems to generate its own temporary CA which can be fetched via HTTP after it's started. So we don't know the CA beforehand and thus we can't even override `pkgs.cacert` or amend `/etc/ssl/certs/ca-certs.crt`.

`pythonPackages.certifi` is still overridden because it has it's own CA trust store (I agree with @flokli that this is technically a bug) that is used by `simp_le`. The snakeoil CA and cert is only used to verify requests to `acme-v02.api.letsencrypt.org` but nothing else.

EDIT: Or to make it more clear: By using pebble, I think the module can't work as you designed it.
