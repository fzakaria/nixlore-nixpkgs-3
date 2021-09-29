From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Wed, 29 Sep 2021 11:43:44 +0000
Message-ID: <80068.rc718424578@nixpkgs.nixlore.dev>
In-Reply-To: <80068.rc718242484@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev> <80068.rc718242484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#discussion_r718424578
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/docker-tools.nix b/nixos/tests/docker-tools.nix
> @@ -378,5 +378,10 @@ import ./make-test-python.nix ({ pkgs, ... }: {
>          docker.succeed(
>              "docker run --rm ${examples.layeredImageWithFakeRootCommands.imageName} sh -c 'stat -c '%u' /home/jane | grep -E ^1000$'"
>          )
> +
> +    with subtest("exportImage produces a valid tarball"):
> +        docker.succeed(
> +            "tar -tf ${examples.exportBash} > /dev/null"
> +        )

We can check for the existance of bash, since we're testing on the bash docker image it should exist in bin/bash. I've pushed a commit that checks this path is in the archive.
