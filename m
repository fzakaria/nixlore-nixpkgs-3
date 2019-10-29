From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] nixos: add python testing support
Date: Tue, 29 Oct 2019 12:18:33 +0000
Message-ID: <71684.rc340040517@nixpkgs.nixlore.dev>
In-Reply-To: <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
References: <71684@nixpkgs.nixlore.dev> <71684.patch.ac97edf01336@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71684#discussion_r340040517
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/lib/testing-python.nix b/nixos/lib/testing-python.nix
> @@ -0,0 +1,266 @@
> [...]
> +    name = "nixos-test-driver";
> +
> +    buildInputs = [ makeWrapper python3Full ];
> +
> +    dontUnpack = true;
> +
> +    preferLocalBuild = true;
> +

Could there be a `checkPhase` that runs `pylint --errors-only` and `black --check` to verify logically as much as possible and that we have a common style (without style discussions)
https://github.com/psf/black
