From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] Worldengine
Date: Wed, 21 Dec 2016 13:15:09 +0000
Message-ID: <21321.rc93435180@nixpkgs.nixlore.dev>
In-Reply-To: <21321.patch.ec9500793666@nixpkgs.nixlore.dev>
References: <21321@nixpkgs.nixlore.dev> <21321.patch.ec9500793666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21321#discussion_r93435180
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -27805,6 +27805,36 @@ in {
> [...]
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/w/worldengine/${name}.tar.gz";
> +      sha256 = "0wnpp0zm4idc4242a970yf1blf8y2f1ikwha0q781wfz1dg4z0i6";
> +    };
> +
> +    propagatedBuildInputs = with self; [ noise numpy pyplatec protobuf3_1 purepng argparse h5py gdal ];
> +    doCheck = true;

this flag is implicit for `doCheck`
