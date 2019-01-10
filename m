From: "offlinehacker" <offlinehacker@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: allow to pass extraCommands, uid and gid to buildLayered image
Date: Thu, 10 Jan 2019 15:02:42 +0000
Message-ID: <52870.rc246792620@nixpkgs.nixlore.dev>
In-Reply-To: <52870.rc246788059@nixpkgs.nixlore.dev>
References: <52870@nixpkgs.nixlore.dev> <52870.rc246788059@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52870#discussion_r246792620
X-GitHub-Login: offlinehacker
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/build-support/docker/default.nix b/pkgs/build-support/docker/default.nix
> @@ -316,13 +316,20 @@ rec {
> [...]
>    }:
>      runCommand "${name}-customisation-layer" {
>        buildInputs = [ jshon rsync tarsum ];
> +      inherit extraCommands;
>      }
>      ''
>        cp -r ${contents}/ ./layer
> +      chmod ug+w layer

good point, fixed
