From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flexget: fix build
Date: Sat, 01 Jun 2019 16:25:37 +0000
Message-ID: <62258.rc289610929@nixpkgs.nixlore.dev>
In-Reply-To: <62258.patch.c86f50122ff3@nixpkgs.nixlore.dev>
References: <62258@nixpkgs.nixlore.dev> <62258.patch.c86f50122ff3@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62258#discussion_r289610929
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zxcvbn/default.nix b/pkgs/development/python-modules/zxcvbn/default.nix
> @@ -0,0 +1,21 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "151bd816817e645e9064c354b13544f85137ea3320ca3be1fb6873ea75ef7dc1";
> +  };
> +
> +  # No tests in archive
> +  doCheck = false;

Isn't it possible to use the GitHub archive here to have a running test suite?
