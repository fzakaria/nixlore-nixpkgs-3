From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.phik: init at 0.9.8
Date: Wed, 16 Oct 2019 23:46:59 +0000
Message-ID: <71248.rc335757443@nixpkgs.nixlore.dev>
In-Reply-To: <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
References: <71248@nixpkgs.nixlore.dev> <71248.patch.e22d5c10edab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71248#discussion_r335757443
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

These can probably be made `buildInputs` instead of `propagatedBuildInputs`. Really I don't think they should be needed at all, since they're seem to be just for the tests which aren't being run, but I think there is a mistake in the `setup.py` (I think this line shouldn't exist: https://github.com/KaveIO/PhiK/blob/v0.9.8/setup.py#L47) which makes them necessary. Maybe also add `jupyter_client` and `pytest` as `buildInputs`.

Maybe someone more experienced has opinions on whether the 'mistake' I mentioned should be patched out/fixed upstream, or if it's fine as is?
