From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.image-match: init at 1.1.2
Date: Wed, 18 Jul 2018 08:09:12 +0000
Message-ID: <43723.rc203286456@nixpkgs.nixlore.dev>
In-Reply-To: <43723.rc203285384@nixpkgs.nixlore.dev>
References: <43723@nixpkgs.nixlore.dev> <43723.rc203285384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43723#discussion_r203286456
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/image-match/default.nix b/pkgs/development/python-modules/image-match/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ascribe";
> +    repo = "image-match";
> +    rev = "1c5f3170555540bdf43ff8b8189c4e8c13a8b950";
> +    sha256 = "0vlmpidmhkpgdzw2k03x5layhijcrjpmyfd93yv2ls77ihz00ix5";
> +  };
> +
> +  buildInputs = [ pytestrunner ];

The `pytestrunner` is part of the `setup_requires`, I thought that meant it was required regardless of tests.
