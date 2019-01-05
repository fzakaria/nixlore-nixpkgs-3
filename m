From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.dockerfile-parse: init at 0.0.13
Date: Sat, 05 Jan 2019 21:53:17 +0000
Message-ID: <53422.rc245489712@nixpkgs.nixlore.dev>
In-Reply-To: <53422@nixpkgs.nixlore.dev>
References: <53422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53422#discussion_r245489712
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/python-snappy/default.nix b/pkgs/development/python-modules/python-snappy/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +
> +  preCheck = ''
> +    export PYTHONPATH=$out/${python.sitePackages}:$PYTHONPATH
> +  '';
> +
> +  meta = with stdenv.lib; {
> +    description = "Python bindings for the snappy google library";
> +    homepage = "https://github.com/andrix/${pname}";

```suggestion
    homepage = "https://github.com/andrix/python-snappy";
```
I tend to not do this so people can visit the link easily when reading the code.
