From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.arviz: init at 0.5.1
Date: Sun, 24 Nov 2019 03:58:17 +0000
Message-ID: <73988.rc349901812@nixpkgs.nixlore.dev>
In-Reply-To: <73988.rc349892407@nixpkgs.nixlore.dev>
References: <73988@nixpkgs.nixlore.dev> <73988.rc349892407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73988#discussion_r349901812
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

```suggestion
    HOME=$TMPDIR pytest arviz/tests/test_{utils,data}.py
```
