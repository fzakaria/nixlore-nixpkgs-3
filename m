From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Fri, 12 Jul 2019 02:45:03 +0000
Message-ID: <63545.rc302809347@nixpkgs.nixlore.dev>
In-Reply-To: <63545.patch.04e0eea3fea4@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.patch.04e0eea3fea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r302809347
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/channels_redis/default.nix b/pkgs/development/python-modules/channels_redis/default.nix
> @@ -0,0 +1,41 @@
> +{ stdenv
> +, fetchFromGitHub
> +, buildPythonPackage
> +, redis, msgpack, channels, aioredis, async_generator, pytest
> +}:
> +buildPythonPackage rec {
> +
> +  pname = "channels_redis";

Please normalize `pname` to `channel-redis`.
