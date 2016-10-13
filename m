From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] homeassistant: [WIP] init at 0.30.2
Date: Thu, 13 Oct 2016 11:03:07 +0000
Message-ID: <19508.rc83191543@nixpkgs.nixlore.dev>
In-Reply-To: <19508.patch.ff2fdfc3be56@nixpkgs.nixlore.dev>
References: <19508@nixpkgs.nixlore.dev> <19508.patch.ff2fdfc3be56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19508#discussion_r83191543
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -30078,6 +30095,27 @@ in modules // {
> [...]
> +    version = "0.9.3";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/v/${pname}/${name}.tar.gz";
> +      sha256 = "0s651rxvnwri8dwq5zy8s8f65qif2zzdbv3bpfm4qxbklbyi2npd";
> +    };
> +
> +    buildInputs = with self; [ nose ];

and you've checked whether the tests run?
