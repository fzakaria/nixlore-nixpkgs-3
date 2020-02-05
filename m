From: "timstott" <timstott@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docker-containers: Don't unconditionally prune images
Date: Wed, 05 Feb 2020 10:46:15 +0000
Message-ID: <79253.rc375183074@nixpkgs.nixlore.dev>
In-Reply-To: <79253.patch.77e4b5d5510f@nixpkgs.nixlore.dev>
References: <79253@nixpkgs.nixlore.dev> <79253.patch.77e4b5d5510f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79253#discussion_r375183074
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/virtualisation/docker-containers.nix b/nixos/modules/virtualisation/docker-containers.nix
> @@ -220,10 +220,9 @@ let
>          ++ map escapeShellArg container.cmd
>        );
>  
> -      ExecStartPre = ["-${pkgs.docker}/bin/docker rm -f ${name}"
> -                      "-${pkgs.docker}/bin/docker image prune -f"] ++

I wasn't able to find out why this was added in the first place https://github.com/NixOS/nixpkgs/commit/508343962ea26e9da9a4c0c10009bfba85f50021#diff-a632ec0d1be978f9f4d3736c79cc51c3R224.

I thought maybe as a mean to ensure the image is always pulled, however it couldn't have worked provided the image needs to be in a dangling state [(SO about dangling images)](https://stackoverflow.com/a/45143234/1806023).

A better way to ensure the latest image is used (to avoid outdated local cache) would be to always pull the image, which @mkaito added in the same PR, but then removed due to this [comment](https://github.com/NixOS/nixpkgs/pull/78366#discussion_r371124557) because it was systematically pulling. While we may not want to always pull the image, making this available as an option is a very valid use case.
