From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixosTests.nginx*: port to python
Date: Thu, 26 Dec 2019 17:54:12 +0000
Message-ID: <74072.rc361503697@nixpkgs.nixlore.dev>
In-Reply-To: <74072.rc350317871@nixpkgs.nixlore.dev>
References: <74072@nixpkgs.nixlore.dev> <74072.rc350317871@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74072#discussion_r361503697
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/nginx-sso.nix b/nixos/tests/nginx-sso.nix
> @@ -27,18 +27,20 @@ import ./make-test.nix ({ pkgs, ... }: {
> [...]
>  
> -    $machine->waitForUnit("nginx-sso.service");
> -    $machine->waitForOpenPort(8080);
> +    machine.wait_for_unit("nginx-sso.service")
> +    machine.wait_for_open_port(8080)
>  
>      # No valid user -> 401.
> -    $machine->fail("curl -sSf http://localhost:8080/auth");

Done :)
