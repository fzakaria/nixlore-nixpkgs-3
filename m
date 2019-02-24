From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Initialize python pyviz stack and intake
Date: Sun, 24 Feb 2019 16:18:29 +0000
Message-ID: <56303.rc259628344@nixpkgs.nixlore.dev>
In-Reply-To: <56303.patch.f6719efd836c@nixpkgs.nixlore.dev>
References: <56303@nixpkgs.nixlore.dev> <56303.patch.f6719efd836c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/56303#discussion_r259628344
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hvplot/default.nix b/pkgs/development/python-modules/hvplot/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +  propagatedBuildInputs = [
> +    bokeh
> +    holoviews
> +    pandas
> +  ];
> +
> +  checkPhase = ''
> +    HOME=$(mktemp -d) python setup.py test

```suggestion
    HOME=$(mktemp -d) ${python.interpreter} setup.py test
```
However, exporting `$HOME` in `preCheck` is better.
