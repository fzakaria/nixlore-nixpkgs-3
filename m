From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python.pkgs.pytest-watch: init at 4.2.0
Date: Thu, 11 Apr 2019 08:48:40 +0000
Message-ID: <59295.rc274320290@nixpkgs.nixlore.dev>
In-Reply-To: <59295.rc274248282@nixpkgs.nixlore.dev>
References: <59295@nixpkgs.nixlore.dev> <59295.rc274248282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59295#discussion_r274320290
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-watch/default.nix b/pkgs/development/python-modules/pytest-watch/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +  version = "4.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1fflnd3varpqy8yzcs451n8h7wmjyx1408qdin5p2qdksl1ny4q6";
> +  };
> +
> +  propagatedBuildInputs = [ colorama docopt watchdog pytest ];

For `pytest`, we usually make an exception and put it in `buildInputs` so that packages using `pytest-watch` can decide whether to use `pytest` or `pytest_3`.
