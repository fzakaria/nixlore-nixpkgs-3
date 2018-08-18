From: "bhipple" <bhipple@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scs: init at 2.0.2
Date: Sat, 18 Aug 2018 04:09:05 +0000
Message-ID: <45294.rc211064343@nixpkgs.nixlore.dev>
In-Reply-To: <45294.patch.6cf391d79987@nixpkgs.nixlore.dev>
References: <45294@nixpkgs.nixlore.dev> <45294.patch.6cf391d79987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45294#discussion_r211064343
X-GitHub-Login: bhipple
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/science/math/scs/default.nix b/pkgs/development/libraries/science/math/scs/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    sed -i 's/#-lgfortran/-lgfortran/' scs.mk
> +  '';
> +
> +  doCheck = true;
> +  checkPhase = ''
> +    ./out/demo_socp_indirect 42
> +  '';
> +

Upstream makefile doesn't provide standard check/install targets, but I think these get the job done.
