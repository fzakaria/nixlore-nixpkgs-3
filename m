From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python-telegram-bot: init at 9.0.0
Date: Sat, 20 Jan 2018 15:38:10 +0000
Message-ID: <34015.rc162785485@nixpkgs.nixlore.dev>
In-Reply-To: <34015.rc162779599@nixpkgs.nixlore.dev>
References: <34015@nixpkgs.nixlore.dev> <34015.rc162779599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34015#discussion_r162785485
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-telegram-bot/default.nix b/pkgs/development/python-modules/python-telegram-bot/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0a5b4wfc6ms7kblynw2h3ygpww98kyz5n8iibqbdyykwx8xj7hzm";
> +  };
> +
> +  propagatedBuildInputs = [ certifi future ];
> +  doCheck = !isPy3k;

Turns out the tests need network access (obviously). So it should be `doCheck = false`.
