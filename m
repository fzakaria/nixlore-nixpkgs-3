From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.5.18 -> 2018.7.1
Date: Thu, 19 Jul 2018 16:42:50 +0000
Message-ID: <43823.rc203796459@nixpkgs.nixlore.dev>
In-Reply-To: <43823.patch.e06ecf6824b7@nixpkgs.nixlore.dev>
References: <43823@nixpkgs.nixlore.dev> <43823.patch.e06ecf6824b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43823#discussion_r203796459
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/parver/default.nix b/pkgs/development/python-modules/parver/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "05dsjmk3ckd175ln8smxr1f6l6qsrjyd8s5vfqc5x7fii3vgyjmc";
> +  };
> +
> +  propagatedBuildInputs = [ six attrs arpeggio ];
> +  buildInputs = [ pytest hypothesis pretend ];

`checkInputs` for test dependencies
