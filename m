From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.zarr: init at 2.3.2
Date: Thu, 18 Jul 2019 19:26:58 +0000
Message-ID: <65027.rc305079017@nixpkgs.nixlore.dev>
In-Reply-To: <65027.patch.f13e25d3d82a@nixpkgs.nixlore.dev>
References: <65027@nixpkgs.nixlore.dev> <65027.patch.f13e25d3d82a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65027#discussion_r305079017
X-GitHub-Login: jonringer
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

i couldn't get this to compile correctly without:
```suggestion
  checkPhase = ''
    pytest . -k 'not storage'
  '';
  
```
