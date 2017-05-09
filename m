From: "jluttine" <jluttine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.piexif: init at 1.0.12
Date: Tue, 09 May 2017 17:43:10 +0000
Message-ID: <25563.rc115554097@nixpkgs.nixlore.dev>
In-Reply-To: <25563.rc115135075@nixpkgs.nixlore.dev>
References: <25563@nixpkgs.nixlore.dev> <25563.rc115135075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25563#discussion_r115554097
X-GitHub-Login: jluttine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/piexif/default.nix b/pkgs/development/python-modules/piexif/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +
> +  # pillow needed for unit tests
> +  buildInputs = [ pillow ];
> +
> +  # No .tar.gz source available at PyPI, only .zip source, so need to use
> +  # fetchurl because fetchPypi doesn't support .zip.
> +  src = fetchurl {
> +    url = "mirror://pypi/packages/source/p/${pname}/${name}.zip";

I made that change. Strange that I didn't get any download failures with that previous url.
