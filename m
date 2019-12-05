From: "liamdiprose" <liamdiprose@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Thu, 05 Dec 2019 00:16:27 +0000
Message-ID: <70840.rc354053694@nixpkgs.nixlore.dev>
In-Reply-To: <70840.rc345344502@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev> <70840.rc345344502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#discussion_r354053694
X-GitHub-Login: liamdiprose
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aioinflux/default.nix b/pkgs/development/python-modules/aioinflux/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +    rev = "v${version}";
> +    sha256 = "0cvzkd05i8bzh76m75s7na2gb0kh5msyyz60ajxpj2by9x6qkxmc";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp pytz ciso8601 pandas ];
> +
> +  # Tests require local networking so won't run in the sandbox
> +  doCheck = false;

Yeah, I've had trouble with the logic, and spent alot of time in that section of the mypy docs. 

I guess nothing beats actually running the code in the interpreter, and any python package worth packaging will have good test coverage anyway.
