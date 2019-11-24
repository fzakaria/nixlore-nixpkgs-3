From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixosTests.wordpress: port to python
Date: Sun, 24 Nov 2019 23:14:02 +0000
Message-ID: <73993.rc349954992@nixpkgs.nixlore.dev>
In-Reply-To: <73993.rc349948260@nixpkgs.nixlore.dev>
References: <73993@nixpkgs.nixlore.dev> <73993.rc349948260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73993#discussion_r349954992
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/wordpress.nix b/nixos/tests/wordpress.nix
> @@ -23,19 +27,31 @@ import ./make-test.nix ({ pkgs, ... }:
> [...]
>  
> +    with subtest("wordpress-init went through"):
> +        for site_name in site_names:
> +            info = machine.get_unit_info(f"wordpress-init-{site_name}")
> +            assert info.Result == "success"
> +
> +    with subtest("secret keys are set"):
> +        re.compile(r"^define.*NONCE_SALT.{64,};$")

It's raw string literal that doesn't interpret backslash escapes which is useful when working with regular expressions.

Proposed fix: #74086
