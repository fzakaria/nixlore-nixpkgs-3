From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.distributed: 1.15.1 -> 1.22.1
Date: Fri, 31 Aug 2018 11:14:33 +0000
Message-ID: <44657.rc214320952@nixpkgs.nixlore.dev>
In-Reply-To: <44657.patch.05890dda3db1@nixpkgs.nixlore.dev>
References: <44657@nixpkgs.nixlore.dev> <44657.patch.05890dda3db1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44657#discussion_r214320952
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/joblib/default.nix b/pkgs/development/python-modules/joblib/default.nix
> @@ -1,29 +1,35 @@
> [...]
> +    owner = "joblib";
> +    repo = pname;
> +    rev = version;
> +    sha256 = "0qckqsqa5m2f85hdm0q18i3aajn56vx47dam8wdzpvncgw5g68lv";
>    };
>  
> -  checkInputs = [ sphinx numpydoc pytest ];
> +  checkInputs = [ sphinx numpydoc pytest python-lz4 ];

I think we can include `python-lz4` in `propagatedBuildInputs`. It's their "faster alternative to zlib and gzip for compressed serialization."
