From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bravado-core: init at 5.16.1
Date: Fri, 28 Feb 2020 17:55:36 +0000
Message-ID: <81186.rc385837940@nixpkgs.nixlore.dev>
In-Reply-To: <81186.patch.cdd572d29d04@nixpkgs.nixlore.dev>
References: <81186@nixpkgs.nixlore.dev> <81186.patch.cdd572d29d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81186#discussion_r385837940
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bravado-core/default.nix b/pkgs/development/python-modules/bravado-core/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +  checkInputs = [
> +    mypy-extensions
> +    pytest
> +    mock
> +    pytest-benchmark
> +  ];
> +
> +  checkPhase = ''python -m pytest  --benchmark-skip'';

to support pypy and other alternative interpreters
```suggestion
  checkPhase = ''pytest  --benchmark-skip'';
```
