From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] doh-proxy: init at 0.0.8
Date: Tue, 30 Oct 2018 14:10:04 +0000
Message-ID: <49158.rc229321100@nixpkgs.nixlore.dev>
In-Reply-To: <49158.rc229294899@nixpkgs.nixlore.dev>
References: <49158@nixpkgs.nixlore.dev> <49158.rc229294899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49158#discussion_r229321100
X-GitHub-Login: alyssais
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

That works. I could just use fetchFromGitHub, since it was the commit immediately after the release. That might make it more obvious that it can be dropped whenever the next version is released.
