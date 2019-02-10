From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-rss: init at 0.2.4
Date: Sun, 10 Feb 2019 22:22:31 +0000
Message-ID: <55534.rc255359050@nixpkgs.nixlore.dev>
In-Reply-To: <55534.patch.255d4af16241@nixpkgs.nixlore.dev>
References: <55534@nixpkgs.nixlore.dev> <55534.patch.255d4af16241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55534#discussion_r255359050
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailman-rss/default.nix b/pkgs/development/python-modules/mailman-rss/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "1brrik70jyagxa9l0cfmlxvqpilwj1q655bphxnvjxyganxf4c00";
> +  };
> +
> +  propagatedBuildInputs = [ dateutil future requests beautifulsoup4 ];
> +
> +  doCheck = false;

:smile: I always forgot the comment
```suggestion
  # No tests in Pypi Tarball
  doCheck = false;
```
