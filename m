From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add SGX packages
Date: Sat, 26 Oct 2019 21:48:49 +0000
Message-ID: <71529.rc339317186@nixpkgs.nixlore.dev>
In-Reply-To: <71529.patch.75f0dea12e90@nixpkgs.nixlore.dev>
References: <71529@nixpkgs.nixlore.dev> <71529.patch.75f0dea12e90@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71529#discussion_r339317186
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/intel-aesmd.nix b/nixos/modules/services/hardware/intel-aesmd.nix
> @@ -0,0 +1,43 @@
> [...]
> +    users.groups.aesmd = {
> +    };
> +
> +    users.users.aesmd = {
> +      description = "aesmd user";
> +    };
> +
> +    environment.systemPackages = [ cfg.package ];

Does this package have some use in the user environment? If not this can be removed
