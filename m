From: "aszlig" <aszlig@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/dhparams: Introduce a 'stateful' option
Date: Thu, 26 Apr 2018 15:25:27 +0000
Message-ID: <39526.rc184430847@nixpkgs.nixlore.dev>
In-Reply-To: <39526.rc184419610@nixpkgs.nixlore.dev>
References: <39526@nixpkgs.nixlore.dev> <39526.rc184419610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39526#discussion_r184430847
X-GitHub-Login: aszlig
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/security/dhparams.nix b/nixos/modules/security/dhparams.nix
> @@ -1,10 +1,38 @@
> [...]
> +
> +  paramsSubmodule = { name, config, ... }: {
> +    options.bits = mkOption {
> +      type = types.addCheck types.int (b: b >= 16) // {
> +        name = "bits";
> +        description = "integer of at least 16 bits";
> +      };
> +      default = 4096;

I agree with you that 4096 bit is too much, so I'll change it to 2048 instead which is also the OpenSSL default for `numbits`. Another thing I have been thinking about is for users to be able to set the default size for all of the dhparams generated.
