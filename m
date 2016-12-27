From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.joblib: skip failing test on darwin
Date: Tue, 27 Dec 2016 16:25:25 +0000
Message-ID: <21437.rc93947080@nixpkgs.nixlore.dev>
In-Reply-To: <21437.patch.5af946bd2cd1@nixpkgs.nixlore.dev>
References: <21437@nixpkgs.nixlore.dev> <21437.patch.5af946bd2cd1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21437#discussion_r93947080
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -9336,6 +9336,11 @@ in {
>  
>      buildInputs = with self; [ nose sphinx numpydoc ];
>  
> +    # Failing test on Darwin
> +    patchPhase = '''' + optionalString stdenv.isDarwin ''
> +      sed -i 's/test_dispatch_multiprocessing/_test_dispatch_multiprocessing/' joblib/test/test_parallel.py
> +    '';
> +

you will need to append this to my `postPatch` instead
