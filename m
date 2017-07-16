From: "cleverca22" <cleverca22@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] enable split-output builds for all haskellPackages
Date: Sun, 16 Jul 2017 17:48:08 +0000
Message-ID: <27196.rc127612657@nixpkgs.nixlore.dev>
In-Reply-To: <27196.rc127608227@nixpkgs.nixlore.dev>
References: <27196@nixpkgs.nixlore.dev> <27196.rc127608227@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27196#discussion_r127612657
X-GitHub-Login: cleverca22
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

you would have to read the contents of the cabal file, and potentially the `Setup.hs` if they have modified it

the only other option (which i have temporarily turned back on to skip ahead), is to just make an empty data output always
