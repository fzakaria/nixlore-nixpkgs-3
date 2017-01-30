From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] Nikola CMS: init at 7.8.3
Date: Mon, 30 Jan 2017 17:04:08 +0000
Message-ID: <22147.rc98488414@nixpkgs.nixlore.dev>
In-Reply-To: <22147.patch.5b752476ef98@nixpkgs.nixlore.dev>
References: <22147@nixpkgs.nixlore.dev> <22147.patch.5b752476ef98@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22147#discussion_r98488414
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6481,6 +6481,28 @@ in {
> [...]
> +    name = "${pname}-${version}";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/d/${pname}/${name}.tar.gz";
> +      sha256 = "0ghj3bsrc5bm30w97bn8nvf5jlabg06xs16g7284mimyr7q9z0j0";
> +    };
> +
> +    propagatedBuildInputs = with self; [ cloudpickle pyinotify pytest ];

does it need pytest during runtime??
