From: "schonfinkel" <schonfinkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tesserocr: init at 2.5.0
Date: Thu, 28 Nov 2019 00:56:35 +0000
Message-ID: <74389.rc351552592@nixpkgs.nixlore.dev>
In-Reply-To: <74389.rc351542235@nixpkgs.nixlore.dev>
References: <74389@nixpkgs.nixlore.dev> <74389.rc351542235@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74389#discussion_r351552592
X-GitHub-Login: schonfinkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tesserocr/default.nix b/pkgs/development/python-modules/tesserocr/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "2.5.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0nj33mwvppacy6p5mqk9a4x26hx9ailshgad84ks60wyms6rgjiv";
> +  };
> +
> +  buildInputs = [ cython leptonica tesseract pkg-config ];

Putting `tesseract` and `leptonica` in `nativeBuildInputs` makes the build fail.
