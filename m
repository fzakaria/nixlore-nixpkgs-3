From: "ersinakinci" <ersinakinci@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.polyline: init at 1.4.0
Date: Fri, 06 Dec 2019 15:54:19 +0000
Message-ID: <75071.rc354900848@nixpkgs.nixlore.dev>
In-Reply-To: <75071.rc354717171@nixpkgs.nixlore.dev>
References: <75071@nixpkgs.nixlore.dev> <75071.rc354717171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/75071#discussion_r354900848
X-GitHub-Login: ersinakinci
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

@jonringer, I don't work with Python extensively and haven't used setuptools before. Does setuptools require specific, pinned version numbers (i.e., `==x.x.x`) instead of ranges (i.e., `>=x.x.x`)? I'm not clear on whether the decision to pin the testing packages to particular version numbers is a constraint of the tooling or a subjective choice made by the original developer.
