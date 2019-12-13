From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] python3packages.stytra: init at 0.8.26
Date: Fri, 13 Dec 2019 00:42:50 +0000
Message-ID: <72353.rc357439795@nixpkgs.nixlore.dev>
In-Reply-To: <72353.patch.021e581beb69@nixpkgs.nixlore.dev>
References: <72353@nixpkgs.nixlore.dev> <72353.patch.021e581beb69@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72353#discussion_r357439795
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/flammkuchen/default.nix b/pkgs/development/python-modules/flammkuchen/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  ];
> +
> +  propagatedBuildInputs = [
> +    numpy
> +    scipy
> +    tables
> +    pandas
> +  ];

```suggestion
  ] ++ lib.optionals isPy27 [ configparser ];
```
otherwise you get:
```
warning: ignoring the user-specified setting 'sandbox', because it is a restricted setting and you are not a trusted user
builder for '/nix/store/643f846aw8mdlblbx738am6hyhgayslc-python2.7-flammkuchen-0.9.1.drv' failed with exit code 1; last 10 log lines:
      from configparser import ConfigParser
  ImportError: No module named configparser


  ----------------------------------------------------------------------
  Ran 1 test in 0.000s

  FAILED (errors=1)
  Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
  error: Test failed: <unittest.runner.TextTestResult run=1 errors=1 failures=0>
cannot build derivation '/nix/store/fqpy9j40cw5dn0m9sdclaricw7z9aj1n-env.drv': 1 dependencies couldn't be built
[17 built (1 failed), 19 copied (228.5 MiB), 45.0 MiB DL]
error: build of '/nix/store/fqpy9j40cw5dn0m9sdclaricw7z9aj1n-env.drv' failed
https://github.com/NixOS/nixpkgs/pull/72353
1 package failed to build:
python27Packages.flammkuchen
```
