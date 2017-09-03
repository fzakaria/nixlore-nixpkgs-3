From: "eqyiel" <eqyiel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] awsebcli: init at 3.10.5
Date: Sun, 03 Sep 2017 02:47:22 +0000
Message-ID: <28428.rc136707132@nixpkgs.nixlore.dev>
In-Reply-To: <28428.rc136691506@nixpkgs.nixlore.dev>
References: <28428@nixpkgs.nixlore.dev> <28428.rc136691506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28428#discussion_r136707132
X-GitHub-Login: eqyiel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/virtualization/awsebcli/default.nix b/pkgs/tools/virtualization/awsebcli/default.nix
> @@ -0,0 +1,99 @@
> [...]
> +        src = fetchPypi {
> +          inherit (oldAttrs) pname;
> +          inherit version;
> +          sha256 = "0avqkn6362v7k2kg3afb35g4sfdvixjgy890clip4q174p9whhz0";
> +        };
> +      });
> +
> +      docker = super.docker.overridePythonAttrs (oldAttrs: rec {

It's the same package from the same repo (https://github.com/docker/docker-py) but since version 2.0.0 (the version in pkgs/development/python-modules/docker.nix is 2.5.1) they changed the name that you would use to install it with pip.

It's in the release notes here: https://github.com/docker/docker-py/releases/tag/2.0.0

> The name of the pip package is now docker (was: docker-py). New versions of this library will only be published as docker from now on.

Should I create a new derivation for it?
