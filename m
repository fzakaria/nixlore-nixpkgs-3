From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hydron: init at 2018-07-11
Date: Tue, 17 Jul 2018 01:32:52 +0000
Message-ID: <43308.rc202872551@nixpkgs.nixlore.dev>
In-Reply-To: <43308.patch.920f1bc190e7@nixpkgs.nixlore.dev>
References: <43308@nixpkgs.nixlore.dev> <43308.patch.920f1bc190e7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43308#discussion_r202872551
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/hydron/default.nix b/pkgs/servers/hydron/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  name = "hydron-unstable-${version}";
> +  version = "2018-07-15";
> +  rev = "3906ace0b4cf48ba9acccf372377c7feb0665be4";
> +  goPackagePath = "github.com/bakape/hydron";
> +  goDeps = ./deps.nix;
> +
> +  src = fetchFromGitHub {
> +    inherit rev;

Nit: Place the `rev` definition here, because it's not needed as a drv attribute.
