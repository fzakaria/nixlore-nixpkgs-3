From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] htop: 2.02 -> 2.1.0
Date: Mon, 05 Feb 2018 13:49:50 +0000
Message-ID: <34625.rc165976016@nixpkgs.nixlore.dev>
In-Reply-To: <34625.patch.8a72d2a3227f@nixpkgs.nixlore.dev>
References: <34625@nixpkgs.nixlore.dev> <34625.patch.8a72d2a3227f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34625#discussion_r165976016
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/system/htop/default.nix b/pkgs/tools/system/htop/default.nix
> @@ -1,19 +1,23 @@
> [...]
> -    sha256 = "11zlwadm6dpkrlfvf3z3xll26yyffa7qrxd1w72y1kl0rgffk6qp";
>      url = "http://hisham.hm/htop/releases/${version}/${name}.tar.gz";
> +    sha256 = "0j07z0xm2gj1vzvbgh4323k4db9mr7drd7gw95mmpqi61ncvwq1j";
>    };
>  
>    buildInputs =
> -    [ ncurses ] ++
> +    [ ncurses python ] ++

Isn't it sufficient to put this in `nativeBuildInputs`?
