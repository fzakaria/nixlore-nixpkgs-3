From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.docker-containers: Port to python
Date: Thu, 13 Feb 2020 23:01:20 +0000
Message-ID: <80049.rc379167505@nixpkgs.nixlore.dev>
In-Reply-To: <80049.patch.967daec1eee3@nixpkgs.nixlore.dev>
References: <80049@nixpkgs.nixlore.dev> <80049.patch.967daec1eee3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80049#discussion_r379167505
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-containers.nix b/nixos/tests/docker-containers.nix
> @@ -1,30 +1,27 @@
> [...]
> -    startAll;
> -    $docker->waitForUnit("docker-nginx.service");
> -    $docker->waitForOpenPort(8181);
> -    $docker->waitUntilSucceeds("curl http://localhost:8181|grep Hello");
> +    start_all()
> +    docker.wait_for_unit("docker-nginx.service")
> +    docker.wait_for_open_port(8181)
> +    docker.wait_until_succeeds("curl http://localhost:8181 | grep Hello")

Can we not use `grep`?
