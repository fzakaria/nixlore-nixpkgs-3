From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.aioinflux: init at 0.9.0
Date: Thu, 05 Dec 2019 00:34:44 +0000
Message-ID: <70840.rc354058227@nixpkgs.nixlore.dev>
In-Reply-To: <70840.rc345344502@nixpkgs.nixlore.dev>
References: <70840@nixpkgs.nixlore.dev> <70840.rc345344502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70840#discussion_r354058227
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

you can also do `pythonImportsCheck = [ "foo.bar" ];` to essentially run `python -c 'import foo.bar'` 

I use it extensively https://github.com/NixOS/nixpkgs/blob/3140fa89c51233397f496f49014f6b23216667c2/pkgs/tools/admin/azure-cli/default.nix#L168 to ensure that the azure namespace isn't broken by a rogue `__init__.py` file
