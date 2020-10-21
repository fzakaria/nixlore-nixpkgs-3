From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.manticore: init at 0.3.5
Date: Wed, 21 Oct 2020 15:06:59 +0000
Message-ID: <85810.rc509368875@nixpkgs.nixlore.dev>
In-Reply-To: <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
References: <85810@nixpkgs.nixlore.dev> <85810.patch.9bd0d2fa616c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85810#discussion_r509368875
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/manticore/default.nix b/pkgs/development/python-modules/manticore/default.nix
> @@ -0,0 +1,73 @@
> [...]
> +  preCheck = "export PATH=${yices}/bin:${pkgs.z3}/bin:$PATH";
> +  pytestFlagsArray = [
> +    "--ignore=tests/ethereum" # TODO: enable when solc works again
> +    "--ignore=tests/ethereum_bench"
> +  ] ++ lib.optionals (!stdenv.isLinux) [
> +      "--ignore=tests/native"
> +      "--ignore=tests/other/test_locking.py"
> +    ];

```suggestion
  ] ++ lib.optionals (!stdenv.isLinux) [
    "--ignore=tests/native"
    "--ignore=tests/other/test_locking.py"
  ];
```
