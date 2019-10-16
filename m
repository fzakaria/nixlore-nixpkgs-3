From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Wed, 16 Oct 2019 23:09:15 +0000
Message-ID: <71248.rc335748613@nixpkgs.nixlore.dev>
In-Reply-To: <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r335748613
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    nbconvert
> +    pytest-pylint
> +    numba
> +    pandas
> +    matplotlib
> +  ];
> +
> +  # specify unpackPhase here to fix error when trying to unpack wheel file

I think specifying `format = "wheel";` as one of the attributes passed to `buildPythonPackage` (in addition to `fetchPypi`) fixes the problem you've tried to solve here.
