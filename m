From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Wed, 16 Oct 2019 23:50:29 +0000
Message-ID: <71248.rc335758192@nixpkgs.nixlore.dev>
In-Reply-To: <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r335758192
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +  };
> +
> +  propagatedBuildInputs = [
> +    nbconvert
> +    pytest-pylint
> +    numba
> +    pandas
> +    matplotlib

I think `numpy` and `scipy` ought to be added as `propagatedBuildInputs` too: https://github.com/KaveIO/PhiK/blob/v0.9.8/setup.py#L39-L45. They are probably unnecessary as a result of including `pandas` or something, and I'm not sure if there's a policy on this, but it seems sensible.
