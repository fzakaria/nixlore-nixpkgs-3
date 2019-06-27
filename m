From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Thu, 27 Jun 2019 18:30:04 +0000
Message-ID: <63545.rc298312359@nixpkgs.nixlore.dev>
In-Reply-To: <63545.patch.04e0eea3fea4@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.patch.04e0eea3fea4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r298312359
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/channels_redis/default.nix b/pkgs/development/python-modules/channels_redis/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +
> +  propagatedBuildInputs = [
> +    redis
> +    aioredis
> +    msgpack
> +    channels
> +  ];
> +

To enable tests:

```
  src = fetchFromGitHub {
    owner = "django";
    repo = "channels_redis";
    rev = version;
    sha256 = "05niaqjv790mnrvca26kbnvb50fgnk2zh0k4np60cn6ilp4nl0kc";
  };

  checkInputs = [ pytest async_generator ];
  checkPhase = ''
    # ensure tests are running against installed package
    mv channels_redis channels_redis.hidden
    # test_double_receive expects a redis server running
    pytest tests/ -k "not test_double_receive"
  '';
```
