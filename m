From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dj-static: init at 0.0.6
Date: Sun, 04 Dec 2022 20:25:32 +0000
Message-ID: <64527.rc1039025223@nixpkgs.nixlore.dev>
In-Reply-To: <64527.patch.058d3eb15b22@nixpkgs.nixlore.dev>
References: <64527@nixpkgs.nixlore.dev> <64527.patch.058d3eb15b22@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64527#discussion_r1039025223
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/static3/default.nix b/pkgs/development/python-modules/static3/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +    repo = pname;
> +    rev = "refs/tags/v${version}";
> +    hash = "sha256-uFgv+57/UZs4KoOdkFxbvTEDQrJbb0iYJ5JoWWN4yFY=";
> +  };
> +
> +  propagatedBuildInputs = [ genshi ];
> +
> +  checkInputs = [ pytestCheckHook pytest-cov webtest ];

```suggestion
  checkInputs = [ pytestCheckHook webtest ];
```
we do not want to run coverage things. Please remove any setting with substituteInPlace that enable this.
