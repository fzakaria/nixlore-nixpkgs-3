From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] pythonXXPackages.httpserver: init at 1.1.0
Date: Sun, 30 Apr 2017 06:50:21 +0000
Message-ID: <25256.rc114068408@nixpkgs.nixlore.dev>
In-Reply-To: <25256.patch.e2719aacb524@nixpkgs.nixlore.dev>
References: <25256@nixpkgs.nixlore.dev> <25256.patch.e2719aacb524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25256#discussion_r114068408
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -2964,6 +2964,33 @@ in {
> [...]
>    };
>  
> +  httpserver = buildPythonPackage rec {
> +    name = "${pname}-${version}";
> +    pname = "httpserver";
> +    version = "1.1.0";
> +    buildInputs = with self; [ docopt ];
> +    doCheck = false;

why do you disable the tests? If you disable the tests, always include a comment.
