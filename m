From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.bravado-core: init at 5.16.1
Date: Thu, 27 Feb 2020 21:05:59 +0000
Message-ID: <81186.rc385371016@nixpkgs.nixlore.dev>
In-Reply-To: <81186.patch.cdd572d29d04@nixpkgs.nixlore.dev>
References: <81186@nixpkgs.nixlore.dev> <81186.patch.cdd572d29d04@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81186#discussion_r385371016
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/bravado-core/default.nix b/pkgs/development/python-modules/bravado-core/default.nix
> @@ -0,0 +1,52 @@
> [...]
> +    # the following 3 packages are included when jsonschema (3.2) is installed
> +    # as jsonschema[format], which reflects what happens in setup.py
> +    rfc3987
> +    strict-rfc3339
> +    webcolors
> +    jsonpointer
> +    idna
> +  ];

```suggestion
  ] ++ lib.optionals isPy27 [ enum34 [;
```
```
  ERROR: Could not find a version that satisfies the requirement enum34; python_version < "3.4" (from bravado-core==5.16.1) (from versions: none)
  ERROR: No matching distribution found for enum34; python_version < "3.4" (from bravado-core==5.16.1)
cannot build derivation '/nix/store/rpg04rks1lc33izv1z7inhax3l1m9g6i-env.drv': 1 dependencies couldn't be built
[3 built (1 failed), 84 copied (25.0 MiB), 5.1 MiB DL]
error: build of '/nix/store/rpg04rks1lc33izv1z7inhax3l1m9g6i-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/81186
1 package failed to build:
python27Packages.bravado-core
```
