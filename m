From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] home-assistant: make hass cloud integration work
Date: Mon, 16 Apr 2018 06:05:21 +0000
Message-ID: <38653.rc181628958@nixpkgs.nixlore.dev>
In-Reply-To: <38653.patch.c859867e4222@nixpkgs.nixlore.dev>
References: <38653@nixpkgs.nixlore.dev> <38653.patch.c859867e4222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38653#discussion_r181628958
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/warrant/default.nix b/pkgs/development/python-modules/warrant/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +      --replace "python-jose-cryptodome>=1.3.2" "python-jose>=2.0.0"
> +  '';
> +
> +  checkInputs = [ mock ];
> +
> +  propagatedBuildInputs = [ boto3 envs python-jose requests ];
> +
> +  # all the checks are failing

Their Travis build fails, too. So this is to be expected.
