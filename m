From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Tue, 30 Oct 2018 13:01:22 +0000
Message-ID: <49158.rc229294899@nixpkgs.nixlore.dev>
In-Reply-To: <49158.patch.cd1ff3beded0@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev> <49158.patch.cd1ff3beded0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#discussion_r229294899
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aiohttp-remotes/default.nix b/pkgs/development/python-modules/aiohttp-remotes/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    sha256 = "43c3f7e1c5ba27f29fb4dbde5d43b900b5b5fc7e37bf7e35e6eaedabaec4a3fc";
> +  };
> +
> +  propagatedBuildInputs = [ aiohttp ];
> +
> +  # Tests not included in PyPI tarball.
> +  # https://github.com/aio-libs/aiohttp-remotes/pull/57
> +  doCheck = false;

It seems like I was wrong and tests are already included. So please add an appropriate `checkPhase`.
