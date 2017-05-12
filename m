From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-pytest-xdist: disable tests on darwin
Date: Fri, 12 May 2017 17:49:20 +0000
Message-ID: <25725.rc116287345@nixpkgs.nixlore.dev>
In-Reply-To: <25725.rc116163077@nixpkgs.nixlore.dev>
References: <25725@nixpkgs.nixlore.dev> <25725.rc116163077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25725#discussion_r116287345
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytest-xdist/default.nix b/pkgs/development/python-modules/pytest-xdist/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  };
> +
> +  buildInputs = [ pytest setuptools_scm ];
> +  propagatedBuildInputs = [ execnet ];
> +
> +  # Test fails for python3:
> +  # dsession (unittest.loader._FailedTest) ImportError: cannot import name 'collect_one_node'
> +  doCheck = !stdenv.isDarwin;

indeed, I did have to disable some of the tests
