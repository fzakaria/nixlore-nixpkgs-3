From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: simplify some dependency cycles
Date: Mon, 16 Jul 2018 18:36:31 +0000
Message-ID: <43627.rc202781162@nixpkgs.nixlore.dev>
In-Reply-To: <43627.patch.acbee90e2bec@nixpkgs.nixlore.dev>
References: <43627@nixpkgs.nixlore.dev> <43627.patch.acbee90e2bec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43627#discussion_r202781162
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
> @@ -20,9 +20,9 @@ buildPythonPackage rec {
>      sha256 = "063sn5m1966gvm3wrlxczdq4vw0r94h3nd9xpr94qxahpg2r4bpb";
>    };
>  
> -  checkInputs = [ pytest pytest_xdist flaky mock ];
>    propagatedBuildInputs = [ attrs coverage ] ++ lib.optional (!isPy3k) [ enum34 ];
>  
> +  checkInputs = [ pytest pytest_xdist flaky mock ];

unnecessary change
