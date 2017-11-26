From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] OCRmyPDF: v.5.4.3
Date: Sun, 26 Nov 2017 03:08:42 +0000
Message-ID: <32053.rc153058896@nixpkgs.nixlore.dev>
In-Reply-To: <32053.patch.77ab4f03c609@nixpkgs.nixlore.dev>
References: <32053@nixpkgs.nixlore.dev> <32053.patch.77ab4f03c609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32053#discussion_r153058896
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/graphics/ocrmypdf/default.nix b/pkgs/applications/graphics/ocrmypdf/default.nix
> @@ -0,0 +1,56 @@
> [...]
> +    export SETUPTOOLS_SCM_PRETEND_VERSION="${version}"
> +    export LANG=en_US.UTF-8
> +    export LC_ALL=en_US.UTF-8
> +  '';
> +
> +  buildInputs = [ pytest pytest_xdist pytestcov setuptools_scm pytest-helpers-namespace pytestrunner glibcLocales ];
> +
> +  doCheck = false;

Skipping tests might be fine but please add a comment why you are skipping them.
