From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Fri, 12 Jul 2019 20:38:45 +0000
Message-ID: <63545.rc303140924@nixpkgs.nixlore.dev>
In-Reply-To: <63545.rc302809942@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.rc302809942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r303140924
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/channels_redis/default.nix b/pkgs/development/python-modules/channels_redis/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +  propagatedBuildInputs = [
> +    redis
> +    aioredis
> +    msgpack
> +    channels
> +  ];
> +
> +  checkInputs = [ pytest async_generator ];

The path that uses `cryptography` (https://github.com/django/channels_redis/blob/6f6ced8afa126b533fef32461b2ecfd1f8f5a0a3/channels_redis/core.py#L256) doesn't appear to be covered by the tests. There's probably a good argument for including `cryptography` in `propagatedBuildInputs` as it would enable that feature.
