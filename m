From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-packages: bleach 1.4.3 -> 1.5
Date: Wed, 28 Dec 2016 06:57:23 +0000
Message-ID: <21450.rc94000236@nixpkgs.nixlore.dev>
In-Reply-To: <21450.patch.a4ad7871050b@nixpkgs.nixlore.dev>
References: <21450@nixpkgs.nixlore.dev> <21450.patch.a4ad7871050b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21450#discussion_r94000236
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2808,17 +2808,27 @@ in {
> [...]
>        url = "http://github.com/jsocol/bleach/archive/${version}.tar.gz";
> -      sha256 = "0mk8780ilip0m890rapbckngw8k42gca3551kri297pyylr06l5m";
> +      sha256 = "1n0si30bwirr4g802i5355lxjcwkh7fkf5mb2z24hhds08yp2s0d";
>      };
>  
>      buildInputs = with self; [ nose ];
> -    propagatedBuildInputs = with self; [ six html5lib ];
> +    propagatedBuildInputs = with self; [ six html5lib_0_9999999 pytestrunner pytest_303];

Does bleach absolutely need that version of html5lib? And that specific version of pytest? And are pytest and pytestrunner runtime dependencies (that is, `install_requires`)?
