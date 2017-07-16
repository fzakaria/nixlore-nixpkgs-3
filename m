From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Sun, 16 Jul 2017 18:01:22 +0000
Message-ID: <27196.rc127612912@nixpkgs.nixlore.dev>
In-Reply-To: <27196.rc127608227@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev> <27196.rc127608227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#discussion_r127612912
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
> @@ -871,4 +872,63 @@ self: super: {
> [...]
> +  pcre-light = hasNoDataOutput super.pcre-light;
> +  hostname = hasNoDataOutput super.hostname;
> +  prelude-extras = hasNoDataOutput super.prelude-extras;
> +  hxt-charproperties = hasNoDataOutput super.hxt-charproperties;
> +  hxt-unicode = hasNoDataOutput super.hxt-unicode;
> +  primitive = hasNoDataOutput super.primitive;
> +  regex-base = hasNoDataOutput super.regex-base;
> +  logict = hasNoDataOutput super.logict;

Oh, so perhaps `cabal2nix` could generate it automatically? (most packages don't use a custom Setup.hs)
