From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.python-redis-lock: init at 3.3.1
Date: Fri, 07 Jun 2019 17:38:30 +0000
Message-ID: <62668.rc291688499@nixpkgs.nixlore.dev>
In-Reply-To: <62668.patch.535b2d71bcef@nixpkgs.nixlore.dev>
References: <62668@nixpkgs.nixlore.dev> <62668.patch.535b2d71bcef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62668#discussion_r291688499
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-redis-lock/default.nix b/pkgs/development/python-modules/python-redis-lock/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  propagatedBuildInputs = [ redis ];
> +
> +  doCheck = true;
> +
> +  meta = with stdenv.lib; {
> +    homepage = "https://github.com/ionelmc/python-redis-lock";
> +    license = licenses.bsd2;
> +    description = "Lock context manager implemented via redis SETNX/BLPOP.";

```suggestion
    description = "Lock context manager implemented via redis SETNX/BLPOP";
```

We don't use periods at the end of `description`.
