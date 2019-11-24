From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.wordpress: port to python
Date: Sun, 24 Nov 2019 21:26:51 +0000
Message-ID: <73993.rc349948235@nixpkgs.nixlore.dev>
In-Reply-To: <73993.patch.069364f34897@nixpkgs.nixlore.dev>
References: <73993@nixpkgs.nixlore.dev> <73993.patch.069364f34897@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73993#discussion_r349948235
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
> @@ -23,19 +27,31 @@ import ./make-test.nix ({ pkgs, ... }:
> [...]
> +    with subtest("website returns welcome screen"):
> +        for site_name in site_names:
> +            assert "Welcome to the famous" in machine.succeed(f"curl -L {site_name}")
>  
> +    with subtest("wordpress-init went through"):
> +        for site_name in site_names:
> +            info = machine.get_unit_info(f"wordpress-init-{site_name}")
> +            assert info.Result == "success"

This is a dict so you'd have to do
```
assert info["Result"] == "success"
```

to not get an error.
