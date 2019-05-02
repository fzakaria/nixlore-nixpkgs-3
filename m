From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] Some python libraries, mostly scrapying-related
Date: Thu, 02 May 2019 16:27:09 +0000
Message-ID: <60775.rc280498445@nixpkgs.nixlore.dev>
In-Reply-To: <60775.patch.0605ba1acbf7@nixpkgs.nixlore.dev>
References: <60775@nixpkgs.nixlore.dev> <60775.patch.0605ba1acbf7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60775#discussion_r280498445
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/scrapinghub/default.nix b/pkgs/development/python-modules/scrapinghub/default.nix
> @@ -0,0 +1,30 @@
> [...]
> +  propagatedBuildInputs = [ requests retrying six ];
> +
> +  # Prevent unicode decoding error in setup.py
> +  buildInputs = [ glibcLocales ];
> +  LC_ALL = "en_US.UTF-8";
> +
> +  # Tests are network-based
> +  doCheck = false;

They don't have tests scraping from localhost?
