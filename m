From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wordcloud: init at 1.6.0
Date: Mon, 10 Feb 2020 20:32:02 +0000
Message-ID: <79388.rc377300005@nixpkgs.nixlore.dev>
In-Reply-To: <79388.patch.d1adac3f8ded@nixpkgs.nixlore.dev>
References: <79388@nixpkgs.nixlore.dev> <79388.patch.d1adac3f8ded@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79388#discussion_r377300005
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/wordcloud/default.nix b/pkgs/development/python-modules/wordcloud/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    sha256 = "1ncjr90m3w3b4zi23kw6ai11gxahdyah96x8jb2yn2x4573022x2";
> +  };
> +
> +  propagatedBuildInputs = [ matplotlib numpy pillow ];
> +
> +  # Tests require extra dependencies
> +  checkInputs = [ codecov coverage flake8 mock pytest pytestcov pytest-sugar setuptools twine wheel ];
> +  checkPhase = ''

please add comment as to why the tests are being skipped
```suggestion
  # skip tests which make assumptions about installation
  checkPhase = ''
```
