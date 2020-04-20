From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: Add support for custom nixpkgs argument
Date: Mon, 20 Apr 2020 06:32:18 +0000
Message-ID: <85570.rc411126132@nixpkgs.nixlore.dev>
In-Reply-To: <85570.rc411007748@nixpkgs.nixlore.dev>
References: <85570@nixpkgs.nixlore.dev> <85570.rc411007748@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85570#discussion_r411126132
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/containers-custom-pkgs.nix b/nixos/tests/containers-custom-pkgs.nix
> @@ -0,0 +1,42 @@
> [...]
> +    };
> +
> +  testScript = ''
> +    start_all()
> +    machine.wait_for_unit("default.target")
> +    machine.succeed(
> +        "test $(nixos-container run simple -- readlink -f /run/current-system/sw/bin/hello) = ${customPkgs.hello}/bin/hello"
> +    )

I would rather be exlicit about what we're testing than shoehorning this into another test.
