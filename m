From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-containers: Add support for custom nixpkgs argument
Date: Sun, 19 Apr 2020 22:41:09 +0000
Message-ID: <85570.rc411007748@nixpkgs.nixlore.dev>
In-Reply-To: <85570.patch.ab37d7e7ea6f@nixpkgs.nixlore.dev>
References: <85570@nixpkgs.nixlore.dev> <85570.patch.ab37d7e7ea6f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85570#discussion_r411007748
X-GitHub-Login: Ma27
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

Not part of the infrastructure team, but should we really add another VM-test for this? Wouldn't it be easier to add this check to one of the existing `nixos-container` VM-tests? :)
