From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mailman-rss: init at 0.2.4
Date: Sun, 10 Feb 2019 21:14:34 +0000
Message-ID: <55534.rc255356079@nixpkgs.nixlore.dev>
In-Reply-To: <55534.patch.255d4af16241@nixpkgs.nixlore.dev>
References: <55534@nixpkgs.nixlore.dev> <55534.patch.255d4af16241@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55534#discussion_r255356079
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mailman-rss/default.nix b/pkgs/development/python-modules/mailman-rss/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    inherit pname version;
> +    sha256 = "1brrik70jyagxa9l0cfmlxvqpilwj1q655bphxnvjxyganxf4c00";
> +  };
> +
> +  propagatedBuildInputs = [ dateutil future requests beautifulsoup4 ];
> +
> +  checkPhase = ''
> +    python -Wd -m unittest discover

I didn't see a test in the Pypi archive.
So they should be disabled `doCheck = false`.

Typically if there was an extensive test suite we'd do special measures
to get an archive that had them.

Btw, we'd always use the `interpreter` attribute when calling the python executable
```suggestion
    ${python.interpreter} -Wd -m unittest discover
```
