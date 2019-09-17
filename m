From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/digital-ocean-image: init (rebase)
Date: Tue, 17 Sep 2019 22:01:12 +0000
Message-ID: <66978.rc325405012@nixpkgs.nixlore.dev>
In-Reply-To: <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
References: <66978@nixpkgs.nixlore.dev> <66978.patch.8bba28260af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66978#discussion_r325405012
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/digital-ocean-init.nix b/nixos/modules/virtualisation/digital-ocean-init.nix
> @@ -0,0 +1,90 @@
> [...]
> +    type = types.bool;
> +    default = true;
> +    example = true;
> +    description = "Whether to reconfigure the system from Digital Ocean user data";
> +  };
> +  options.virtualisation.digitalOcean.defaultConfigFile = mkOption {
> +    type = types.path;
> +    default = defaultConfigFile.outPath;

I believe `.outPath` isn't needed here, derivations default to using that attribute when coerced to a string.
