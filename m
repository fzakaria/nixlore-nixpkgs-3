From: "mgeisler" <mgeisler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.pex: 1.2.7 -> 1.4.5
Date: Mon, 27 Aug 2018 11:58:49 +0000
Message-ID: <45497.rc212950118@nixpkgs.nixlore.dev>
In-Reply-To: <45497.rc212924128@nixpkgs.nixlore.dev>
References: <45497@nixpkgs.nixlore.dev> <45497.rc212924128@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45497#discussion_r212950118
X-GitHub-Login: mgeisler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pex/default.nix b/pkgs/development/python-modules/pex/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +    sha256 = "04s9qvx87ngfs3m91qsrmk0ll16s0ldrvlxjbg4y1ic4bgsjq3hj";
> +    inherit version;
> +  };
> +
> +  propagatedBuildInputs = [ setuptools wheel requests ];
> +
> +  prePatch = ''
> +    substituteInPlace setup.py --replace 'SETUPTOOLS_REQUIREMENT,' '"setuptools",'

Ah, cool! The new `version.py` file says:
```
# Versions 34.0.0 through 35.0.2 (last pre-36.0.0) de-vendored dependencies which
# causes problems for pex code so we exclude that range.
SETUPTOOLS_REQUIREMENT = 'setuptools>=20.3,<41,!=34.*,!=35.*'
```
which means that using version 40.0.0 should be fine. Thanks for looking this up!
