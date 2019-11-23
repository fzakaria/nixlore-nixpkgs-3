From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.arviz: init at 0.5.1
Date: Sat, 23 Nov 2019 22:05:34 +0000
Message-ID: <73988.rc349892407@nixpkgs.nixlore.dev>
In-Reply-To: <73988.patch.b8853c364199@nixpkgs.nixlore.dev>
References: <73988@nixpkgs.nixlore.dev> <73988.patch.b8853c364199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73988#discussion_r349892407
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arviz/default.nix b/pkgs/development/python-modules/arviz/default.nix
> @@ -0,0 +1,55 @@
> [...]
> +    pymc3
> +    #pystan
> +    emcee
> +  ];
> +
> +  # check requires pymc3, which is currently broken, and pystan, which is not
> +  # yet packaged
> +  doCheck = false;

do you mind selecting a subset of the tests?
```suggestion
  checkPhase = ''
    pytest arviz/tests/test_{utils,data}.py
  '';
```
