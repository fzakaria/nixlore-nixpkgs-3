From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] simp_le: 0.9.0 -> 0.16.0
Date: Wed, 23 Oct 2019 05:00:27 +0000
Message-ID: <71291.rc337850089@nixpkgs.nixlore.dev>
In-Reply-To: <71291.rc337845624@nixpkgs.nixlore.dev>
References: <71291@nixpkgs.nixlore.dev> <71291.rc337845624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71291#discussion_r337850089
X-GitHub-Login: aszlig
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

To elaborate more on that: It's designed in a way to be used as a drop-in module you can use for writing full-network tests that should be as close as possible to the real world, eg. you just throw in `common/resolver.nix` and `common/letsencrypt` and can use the production config of your deployment for testing, without the need to patch in snakeoil certs.

For example, in a few deployments I don't use the ACME module from NixOS, because I need DNS-01 challenges and so can test the implementation by reusing the modules from `tests/common` without doing a lot of extra patching.

Btw., another option here to avoid the rebuilds could be `system.replaceRuntimeDependencies`.
