From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-redis-lock: init at 3.3.1
Date: Fri, 07 Jun 2019 17:59:10 +0000
Message-ID: <62668.rc291695745@nixpkgs.nixlore.dev>
In-Reply-To: <62668.patch.535b2d71bcef@nixpkgs.nixlore.dev>
References: <62668@nixpkgs.nixlore.dev> <62668.patch.535b2d71bcef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62668#discussion_r291695745
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-redis-lock/default.nix b/pkgs/development/python-modules/python-redis-lock/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +
> +  checkInputs = [ pytest process-tests pkgs.redis ];
> +
> +  checkPhase = ''
> +    pytest tests/
> +  '';
> +
> +  propagatedBuildInputs = [ redis ];

```suggestion
  propagatedBuildInputs = [ redis ]
  ++ stdenv.lib.optional withDjango django_redis;
```

How you implement https://github.com/NixOS/nixpkgs/pull/62668/files#r291694999
