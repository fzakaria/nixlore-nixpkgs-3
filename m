From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Thu, 17 Oct 2019 11:38:45 +0000
Message-ID: <71248.rc335954249@nixpkgs.nixlore.dev>
In-Reply-To: <71248.rc335757443@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.rc335757443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r335954249
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/phik/default.nix b/pkgs/development/python-modules/phik/default.nix
> @@ -0,0 +1,47 @@
> [...]
> +    python = "py3";
> +    abi = "none";
> +    platform = "any";
> +    sha256 = "c398452c5c1eea153905666b289c6a153712cf3d58811fa41e2bbbd27a65d678";
> +  };
> +
> +  propagatedBuildInputs = [
> +    nbconvert

Ah yes, https://github.com/NixOS/nixpkgs/pull/71248#discussion_r335763967 works so put them (`nbconvert` and `pytest-pylint`) in `checkInputs`, not `buildInputs`. I'm still convinced the `setup.py` is mistaken, but it shouldn't matter too much.
