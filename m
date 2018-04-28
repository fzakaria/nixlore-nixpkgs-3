From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] pythonPackages.pymc3 init at 3.2
Date: Sat, 28 Apr 2018 19:38:47 +0000
Message-ID: <39660.rc184863367@nixpkgs.nixlore.dev>
In-Reply-To: <39660.patch.fecd36653743@nixpkgs.nixlore.dev>
References: <39660@nixpkgs.nixlore.dev> <39660.patch.fecd36653743@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39660#discussion_r184863367
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pymc3/0001-strip-pytest-cov.patch b/pkgs/development/python-modules/pymc3/0001-strip-pytest-cov.patch
> @@ -0,0 +1,13 @@
> [...]
> +--- a/setup.py
> ++++ b/setup.py
> +@@ -38,7 +38,7 @@ with open(REQUIREMENTS_FILE) as f:
> + if sys.version_info < (3, 4):
> +     install_reqs.append('enum34')
> +
> +-test_reqs = ['pytest', 'pytest-cov']
> ++test_reqs = ['pytest'] # no need for test coverage info in Nix builds

I'd prefer using `substituteInPlace` in `postPatch`, because a patch generally requires more maintenance work.
