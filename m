From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Fri, 12 Jul 2019 20:46:26 +0000
Message-ID: <63545.rc303143338@nixpkgs.nixlore.dev>
In-Reply-To: <63545.rc302809942@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.rc302809942@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r303143338
X-GitHub-Login: worldofpeace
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

yep it is an extra feature
* https://github.com/django/channels_redis/blob/6f6ced8afa126b533fef32461b2ecfd1f8f5a0a3/setup.py#L39

I'd leave that up to the author to decide whether they want it enabled default or not.
