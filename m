From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.polyline: init at 1.4.0
Date: Fri, 06 Dec 2019 08:40:24 +0000
Message-ID: <75071.rc354717171@nixpkgs.nixlore.dev>
In-Reply-To: <75071.patch.8996b69aa476@nixpkgs.nixlore.dev>
References: <75071@nixpkgs.nixlore.dev> <75071.patch.8996b69aa476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75071#discussion_r354717171
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/polyline/default.nix b/pkgs/development/python-modules/polyline/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "0x60lm3ccq9zrcqlzyk041xgr1mi0k9lzyyv3cbbdiq9kb88jzvw";
> +  };
> +
> +  propagatedBuildInputs = [ six ];
> +
> +  # Tests have dependencies that are pinned to specific versions, which makes
> +  # builds that run tests unreliable
> +  doCheck = false;

the only reason why versions matter is because it tries to do a setuptools test phase, which tries to also do an install of the `tests_require` dependencies. Since the package is using the nose test runner, we can just call it directly with the version available on nixpkgs.

```suggestion
  checkInputs = [ flake8 nose ];
  checkPhase = ''
    nosetests
  '';
```
