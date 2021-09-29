From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] dockerTools: fix export
Date: Wed, 29 Sep 2021 07:47:37 +0000
Message-ID: <80068.rc718242484@nixpkgs.nixlore.dev>
In-Reply-To: <80068.patch.020e88bf7a46@nixpkgs.nixlore.dev>
References: <80068@nixpkgs.nixlore.dev> <80068.patch.020e88bf7a46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80068#discussion_r718242484
X-GitHub-Login: roberth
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

Could you check whether some file is present?
A change that omits or moves files should be caught.
