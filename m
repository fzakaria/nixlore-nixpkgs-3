From: "berdario" <berdario@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Upgrade to latest Scrapy with Python3 support. Upgrade/add dependencies:
Date: Sun, 18 Sep 2016 20:49:01 +0000
Message-ID: <18745.rc79314727@nixpkgs.nixlore.dev>
In-Reply-To: <18745.rc79314551@nixpkgs.nixlore.dev>
References: <18745@nixpkgs.nixlore.dev> <18745.rc79314551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18745#discussion_r79314727
X-GitHub-Login: berdario
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17041,6 +17041,29 @@ in modules // {
> [...]
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/p/parsel/${name}.tar.gz";
> +      sha256 = "9c12c370feda864c2f541cecce9bfb3a2a682c6c59c097a852e7b040dc6b8431";
> +    };
> +
> +    buildInputs = with pkgs.python35Packages; [ pytest ];
> +    propagatedBuildInputs = with pkgs.python35Packages; [ six w3lib lxml cssselect ];
> +

yeah, I forgot to make some changes... I tested this only with Python3.5, but ideally should work with all recent versions

I was hoping to catch failures with other Pythons with the CI
