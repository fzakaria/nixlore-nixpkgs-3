From: "alex-ameen" <alex-ameen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Fri, 12 Jul 2019 03:34:53 +0000
Message-ID: <63545.rc302816464@nixpkgs.nixlore.dev>
In-Reply-To: <63545.rc302809347@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.rc302809347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r302816464
X-GitHub-Login: alex-ameen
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

Can I confirm this one?
In this case the package is actually named `channels_redis` (plural with underscore, not dash) consistently in their documentation, homepages, and in dependency lists for all `requirements.txt` files.
Are you sure that we want to alter their convention?
