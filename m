From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixosTests.docker-tools: Port to Python
Date: Thu, 27 Feb 2020 17:12:55 +0000
Message-ID: <80048.rc385250359@nixpkgs.nixlore.dev>
In-Reply-To: <80048.rc379854003@nixpkgs.nixlore.dev>
References: <80048@nixpkgs.nixlore.dev> <80048.rc379854003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80048#discussion_r385250359
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -1,93 +1,139 @@
> [...]
> +            "docker run --rm runasrootextracommands cat runAsRoot",
> +            "docker rmi '${examples.runAsRootExtraCommands.imageName}'",
> +        )
> +
> +    with subtest("Ensure Docker images can use an unstable date"):
> +        docker.succeed(
> +            "docker load --input='${examples.bash}'",
> +            "[ '1970-01-01T00:00:01Z' != "

Done.
