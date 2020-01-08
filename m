From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.measurement: now python3 only
Date: Wed, 08 Jan 2020 08:46:24 +0000
Message-ID: <73122.rc364117302@nixpkgs.nixlore.dev>
In-Reply-To: <73122.patch.d1ffafc22c2b@nixpkgs.nixlore.dev>
References: <73122@nixpkgs.nixlore.dev> <73122.patch.d1ffafc22c2b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/73122#discussion_r364117302
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/measurement/default.nix b/pkgs/development/python-modules/measurement/default.nix
> @@ -1,15 +1,26 @@
> [...]
> +    repo = "python-measurement";
> +    rev = version;
> +    sha256 = "1mk9qg1q4cnnipr6xa72i17qvwwhz2hd8p4vlsa9gdzrcv4vr8h9";
>    };
>  
> -  propagatedBuildInputs = [ pbr six sympy ];
> +  postPatch = ''
> +    sed -i 's|use_scm_version=True|version="${version}"|' setup.py

so we can drop setuptools_scm
