From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.biopython : init at 1.68
Date: Thu, 06 Oct 2016 11:47:07 +0000
Message-ID: <19296.rc82170134@nixpkgs.nixlore.dev>
In-Reply-To: <19296.patch.8ff62102cb82@nixpkgs.nixlore.dev>
References: <19296@nixpkgs.nixlore.dev> <19296.patch.8ff62102cb82@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19296#discussion_r82170134
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2056,6 +2056,35 @@ in modules // {
> [...]
> +    version = "1.68";
> +
> +    src = pkgs.fetchurl {
> +      url = "mirror://pypi/b/biopython/${name}.tar.gz";
> +      sha256 = "07qc7nz0k77y8hf8s18rscvibvm91zw0kkq7ylrhisf8vp8hkp6i";
> +    };
> +
> +    disabled = isPy3k;

according to the readme Python 3.x is supported:
https://github.com/biopython/biopython/tree/biopython-168#python-requirements
