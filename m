From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zarr: init at 2.3.2
Date: Thu, 18 Jul 2019 19:30:48 +0000
Message-ID: <65027.rc305080401@nixpkgs.nixlore.dev>
In-Reply-To: <65027.rc305079017@nixpkgs.nixlore.dev>
References: <65027@nixpkgs.nixlore.dev> <65027.rc305079017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65027#discussion_r305080401
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/zarr/default.nix b/pkgs/development/python-modules/zarr/default.nix
> @@ -0,0 +1,42 @@
> [...]
> +    fasteners
> +    numcodecs
> +  ];
> +
> +  checkInputs = [
> +    pytest
> +  ];
> +

Yeah I'm close to getting this PR to fully work. The issue is that zarr didn't properly remove the azure tests and its thowing errors there. Trying to find a nice workaround
