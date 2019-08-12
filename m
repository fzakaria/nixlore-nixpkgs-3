From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] doh-proxy: 0.0.8 -> 0.0.9
Date: Mon, 12 Aug 2019 10:54:44 +0000
Message-ID: <66118.rc312868845@nixpkgs.nixlore.dev>
In-Reply-To: <66118.patch.7729e1fd783a@nixpkgs.nixlore.dev>
References: <66118@nixpkgs.nixlore.dev> <66118.patch.7729e1fd783a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66118#discussion_r312868845
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/dns/doh-proxy/default.nix b/pkgs/servers/dns/doh-proxy/default.nix
> @@ -1,17 +1,35 @@
> [...]
> -    sha256 = "0mfl84mcklby6cnsw29kpcxj7mh1cx5yw6mjs4sidr1psyni7x6c";
> +    sha256 = "1fxzxipzdvk75yrcr78mpdz8lwpisba67lk4jcwxdnkv6997dwfp";
>    };
>  
> -  propagatedBuildInputs = with python3Packages;
> -    [ aioh2 dnspython aiohttp-remotes pytestrunner flake8 ];
> -  doCheck = false; # Trouble packaging unittest-data-provider
> +  nativeBuildInputs = [ pytestrunner flake8];

```suggestion
  nativeBuildInputs = [ pytestrunner flake8 ];
```
