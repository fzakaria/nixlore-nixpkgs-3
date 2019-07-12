From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Fri, 12 Jul 2019 03:44:11 +0000
Message-ID: <63545.rc302817678@nixpkgs.nixlore.dev>
In-Reply-To: <63545.rc302809347@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.rc302809347@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r302817678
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

For reference:

See https://nixos.org/nixpkgs/manual/#contributing
> Attribute names in python-packages.nix should be normalized according to PEP 0503. This means that characters should be converted to lowercase and . and _ should be replaced by a single - (foo-bar-baz instead of Foo__Bar.baz ) 

And 
> https://nixos.org/nixpkgs/manual/#sec-package-naming
states that dashes are preferred.

I can't recall where the discussion for python packages is specifically.
