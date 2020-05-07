From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vispy: init at 0.6.4
Date: Thu, 07 May 2020 18:40:41 +0000
Message-ID: <79235.rc421714807@nixpkgs.nixlore.dev>
In-Reply-To: <79235.patch.5f57e9fcbe9e@nixpkgs.nixlore.dev>
References: <79235@nixpkgs.nixlore.dev> <79235.patch.5f57e9fcbe9e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79235#discussion_r421714807
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/vispy/default.nix b/pkgs/development/python-modules/vispy/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    cython setuptools_scm setuptools-scm-git-archive
> +  ];
> +
> +  propagatedBuildInputs = [
> +    numpy freetype-py fontconfig libGL
> +  ];
> +
> +  doCheck = false;  # otherwise runs OSX code on linux.

```suggestion
  doCheck = false;  # otherwise runs OSX code on linux.
  pythonImportsCheck = [ "vispy" ];
```
