From: "nlewo" <nlewo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] getdp: init at 3.0.4
Date: Tue, 13 Nov 2018 07:56:46 +0000
Message-ID: <49871.rc232927655@nixpkgs.nixlore.dev>
In-Reply-To: <49871.patch.4f40b5e00e40@nixpkgs.nixlore.dev>
References: <49871@nixpkgs.nixlore.dev> <49871.patch.4f40b5e00e40@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49871#discussion_r232927655
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/math/getdp/default.nix b/pkgs/applications/science/math/getdp/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchurl {
> +    url = "http://getdp.info/src/getdp-${version}-source.tgz";
> +    sha256 = "1ng96vrbcpb6f757mv9sz4pww7h6bhlwwkzxjapgmrjw2avq081z";
> +  };
> +
> +  buildInputs = [ cmake gfortran blas liblapack openmpi ];
> +
> +  enableParallelBuilding = true;

I think it's default behavior of Cmake builds. In this case, this is unnecessary.
