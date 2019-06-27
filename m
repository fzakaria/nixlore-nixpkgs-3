From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.{hiredis,aioredis,channels_redis,django-crispy-forms,django-filter}: init; Added baddecisionsalex to maintainers.
Date: Thu, 27 Jun 2019 18:16:28 +0000
Message-ID: <63545.rc298306892@nixpkgs.nixlore.dev>
In-Reply-To: <63545.patch.b3bfcfc99529@nixpkgs.nixlore.dev>
References: <63545@nixpkgs.nixlore.dev> <63545.patch.b3bfcfc99529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63545#discussion_r298306892
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioredis/default.nix b/pkgs/development/python-modules/aioredis/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "84d62be729beb87118cf126c20b0e3f52d7a42bb7373dc5bcdd874f26f1f251a";
> +  };
> +
> +  propagatedBuildInputs = [
> +    hiredis
> +    async-timeout
> +  ];
> +

I would explicitly set `doCheck = false` with an explanatory comment that it relies on the presence of a redis server.
