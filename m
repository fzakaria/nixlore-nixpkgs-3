From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stups-pierone: init at 1.1.45
Date: Sat, 11 Jan 2020 20:31:14 +0000
Message-ID: <77521.rc365540670@nixpkgs.nixlore.dev>
In-Reply-To: <77521.patch.9493164af444@nixpkgs.nixlore.dev>
References: <77521@nixpkgs.nixlore.dev> <77521.patch.9493164af444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77521#discussion_r365540670
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/stups-pierone/default.nix b/pkgs/development/python-modules/stups-pierone/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +
> +  preCheck = "
> +    export HOME=$TEMPDIR
> +  ";
> +
> +  checkInputs = [
> +    pytest
> +    pytestcov

```suggestion
    pytestcov
    hypothesis
```

to match their setup.py
```
tests_require=['pytest-cov', 'pytest', "hypothesis"],
```

```
  ERROR: Could not find a version that satisfies the requirement hypothesis (from versions: none)
  ERROR: No matching distribution found for hypothesis
  error: Command '['/nix/store/pdq7cyv9ifhrmlshfvyd4cy61dvigicw-python3-3.8.1/bin/python3.8', '-m', 'pip', '--disable-pip-version-check', 'wheel', '--no-deps', '-w', '/build/tmp68vcucek', '--quiet', 'hypothesis']' returned non-zero exit status 1.
cannot build derivation '/nix/store/7gmwx297pck2xm3m0i78dcl8a65rh1kv-env.drv': 2 dependencies couldn't be built
[1 built (2 failed), 0.0 MiB DL]
error: build of '/nix/store/7gmwx297pck2xm3m0i78dcl8a65rh1kv-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/77521
2 package failed to build:
python37Packages.stups-pierone python38Packages.stups-pierone
```
