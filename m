From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonPackages.limnoria: Add optional dependencies and enable tests
Date: Thu, 17 Jun 2021 01:09:32 +0000
Message-ID: <84989.rc653154513@nixpkgs.nixlore.dev>
In-Reply-To: <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
References: <84989@nixpkgs.nixlore.dev> <84989.patch.4eb11fee51fd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84989#discussion_r653154513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/limnoria/default.nix b/pkgs/development/python-modules/limnoria/default.nix
> @@ -15,18 +25,37 @@ buildPythonPackage rec {
> [...]
> +    sqlalchemy
> +    pysocks
> +    mock
> +    cryptography
> +  ];
> +
> +  checkPhase = ''
> +    python scripts/supybot-test --no-network test --plugins-dir=./plugins/

```suggestion
    ${python.interpreter} scripts/supybot-test --no-network test --plugins-dir=./plugins/
```
