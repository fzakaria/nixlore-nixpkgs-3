From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.docker-containers: Port to python
Date: Fri, 14 Feb 2020 07:05:34 +0000
Message-ID: <80049.rc379277247@nixpkgs.nixlore.dev>
In-Reply-To: <80049.rc379167505@nixpkgs.nixlore.dev>
References: <80049@nixpkgs.nixlore.dev> <80049.rc379167505@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80049#discussion_r379277247
X-GitHub-Login: tfc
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

what do you mean?

If something is a one-shot command and we want to see if it has certain content, then we do `assert X in machine.succeed("foo")`, but when we do `wait_until_succeeds` we don't have this option.
