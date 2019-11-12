From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Tue, 12 Nov 2019 17:32:26 +0000
Message-ID: <70840.rc345344502@nixpkgs.nixlore.dev>
In-Reply-To: <70840.patch.6d641f303240@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev> <70840.patch.6d641f303240@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#discussion_r345344502
X-GitHub-Login: jonringer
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

please try to do some tests, you can always scope tests using `pytest -k 'not some_test_string'`
