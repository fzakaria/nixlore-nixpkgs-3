From: "Br1ght0ne" <Br1ght0ne@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.memcached: port to python
Date: Wed, 27 Nov 2019 09:58:55 +0000
Message-ID: <74312.rc351192601@nixpkgs.nixlore.dev>
In-Reply-To: <74312.rc351139190@nixpkgs.nixlore.dev>
References: <74312@nixpkgs.nixlore.dev> <74312.rc351139190@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74312#discussion_r351192601
X-GitHub-Login: Br1ght0ne
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/memcached.nix b/nixos/tests/memcached.nix
> @@ -1,28 +1,24 @@
> [...]
> +    imports = [ ../modules/profiles/minimal.nix ];
> +    services.memcached.enable = true;
>    };
>  
>    testScript = let
>      testScript = pkgs.writeScript "testScript.py" ''
> -      #!${pkgs.python3.withPackages (p: [p.memcached])}/bin/python
> +      #!${pkgs.python3.withPackages (p: [ p.memcached ])}/bin/python

TIL about `writers`, thanks!
