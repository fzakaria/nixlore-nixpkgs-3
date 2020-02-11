From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gunicorn: add 19.x branch for python2.7 support
Date: Tue, 11 Feb 2020 00:33:21 +0000
Message-ID: <79782.rc377397280@nixpkgs.nixlore.dev>
In-Reply-To: <79782.patch.d202e9eac2b3@nixpkgs.nixlore.dev>
References: <79782@nixpkgs.nixlore.dev> <79782.patch.d202e9eac2b3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79782#discussion_r377397280
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/gunicorn/19.nix b/pkgs/development/python-modules/gunicorn/19.nix
> @@ -0,0 +1,39 @@
> [...]
> +  checkPhase = ''
> +    $out/bin/gunicorn --help > /dev/null
> +  '';
> +
> +  pythonImportsCheck = [ "gunicorn" ];
> +
> +  meta = with stdenv.lib; {
> +    homepage = https://pypi.python.org/pypi/gunicorn;

```suggestion
    homepage = "https://github.com/benoitc/gunicorn;
```
