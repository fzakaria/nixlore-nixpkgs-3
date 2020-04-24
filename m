From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/unit: update service configuration and update unit to 1.17
Date: Fri, 24 Apr 2020 05:43:41 +0000
Message-ID: <85225.rc414308905@nixpkgs.nixlore.dev>
In-Reply-To: <85225.rc414298725@nixpkgs.nixlore.dev>
References: <85225@nixpkgs.nixlore.dev> <85225.rc414298725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85225#discussion_r414308905
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/php/unit.nix b/nixos/tests/php/unit.nix
> @@ -0,0 +1,101 @@
> [...]
> +      };
> +    };
> +  };
> +  testScript = ''
> +    machine.wait_for_unit("unit.service")
> +    assert "PHP Version ${pkgs.php72.version}" in machine.succeed("curl -vvv -s http://127.0.0.1:9002/")
> +    assert "PHP Version ${pkgs.php73.version}" in machine.succeed("curl -vvv -s http://127.0.0.1:9003/")
> +    assert "PHP Version ${pkgs.php74.version}" in machine.succeed("curl -vvv -s http://127.0.0.1:9004/")

Php extensions not builded in unit :(
https://github.com/NixOS/nixpkgs/pull/85026#issuecomment-614761982
