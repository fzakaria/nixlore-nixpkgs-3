From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.runway-python: 0.5.7 -> 0.5.9
Date: Sun, 19 Jan 2020 20:50:51 +0000
Message-ID: <78035.rc368321659@nixpkgs.nixlore.dev>
In-Reply-To: <78035.patch.37467335e291@nixpkgs.nixlore.dev>
References: <78035@nixpkgs.nixlore.dev> <78035.patch.37467335e291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78035#discussion_r368321659
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flask-sockets/default.nix b/pkgs/development/python-modules/flask-sockets/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    flask
> +    gevent
> +    gevent-websocket
> +  ];
> +

please add comment as to why there's no tests, and use pythonImportsCheck to make sure at least importing isn't broken
```suggestion

  # upstream doesn't have any tests, single file
  doCheck = false;
  
  pythonImportsCheck = [
    "flask_sockets"
  ];
```
