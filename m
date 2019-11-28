From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.tesserocr: init at 2.5.0
Date: Thu, 28 Nov 2019 03:18:38 +0000
Message-ID: <74389.rc351577651@nixpkgs.nixlore.dev>
In-Reply-To: <74389.patch.9575de78180d@nixpkgs.nixlore.dev>
References: <74389@nixpkgs.nixlore.dev> <74389.patch.9575de78180d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/74389#discussion_r351577651
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tesserocr/default.nix b/pkgs/development/python-modules/tesserocr/default.nix
> @@ -0,0 +1,36 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0nj33mwvppacy6p5mqk9a4x26hx9ailshgad84ks60wyms6rgjiv";
> +  };
> +
> +  buildInputs = [ leptonica tesseract ];
> +  nativeBuildInputs = [ cython pkg-config ];

do you mind switching the order of build and nativeBuild inputs. 

this is a pretty typical ordering to a file:
https://github.com/NixOS/nixpkgs/blob/master/pkgs/development/python-modules/pandas/default.nix
