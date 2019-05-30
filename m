From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyworld: init at 0.2.8
Date: Thu, 30 May 2019 09:06:44 +0000
Message-ID: <62231.rc288914475@nixpkgs.nixlore.dev>
In-Reply-To: <62231.patch.38ef9c6ac888@nixpkgs.nixlore.dev>
References: <62231@nixpkgs.nixlore.dev> <62231.patch.38ef9c6ac888@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62231#discussion_r288914475
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyworld/default.nix b/pkgs/development/python-modules/pyworld/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "b25bc84efb1bfe1fa0e10b19b391ef40b6e1a330a8e31d676befa58614880bb3";
> +  };
> +
> +  nativeBuildInputs = [
> +    cython
> +    stdenv.cc

This should't be needed, `stdenv.cc` should be available in each build environment (unless `stdenvNoCC` is used).
