From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.polyline: init at 1.4.0
Date: Fri, 06 Dec 2019 21:28:15 +0000
Message-ID: <75071.rc355038018@nixpkgs.nixlore.dev>
In-Reply-To: <75071.rc354717171@nixpkgs.nixlore.dev>
References: <75071@nixpkgs.nixlore.dev> <75071.rc354717171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75071#discussion_r355038018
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

no, setuptools doesn't require specific versions, it requires what is specified by `tests_require`. It just happens that this package has pinned versions, e.g `XX==Y.Y`
