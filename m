From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Fri, 12 Jul 2019 02:46:34 +0000
Message-ID: <63545.rc302809631@nixpkgs.nixlore.dev>
In-Reply-To: <63545.patch.04e0eea3fea4@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.patch.04e0eea3fea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r302809631
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/channels_redis/default.nix b/pkgs/development/python-modules/channels_redis/default.nix
> @@ -0,0 +1,41 @@
> [...]
> +    # test_double_receive expects a redis server running.
> +    pytest tests/ -k "not test_double_receive"
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    homepage = "http://github.com/django/channels_redis";
> +    license = licenses.bsdOriginal;
> +    description = "A Django Channels channel layer that uses Redis as its backing store";

```suggestion
    description = "Redis channel layer backend for Django Channels";
```
