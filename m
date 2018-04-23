From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [RDY] Vdirsyncer update
Date: Mon, 23 Apr 2018 07:59:09 +0000
Message-ID: <39195.rc183304407@nixpkgs.nixlore.dev>
In-Reply-To: <39195.patch.49f55fa33759@nixpkgs.nixlore.dev>
References: <39195@nixpkgs.nixlore.dev> <39195.patch.49f55fa33759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/39195#discussion_r183304407
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/vdirsyncer/default.nix b/pkgs/tools/misc/vdirsyncer/default.nix
> @@ -1,33 +1,61 @@
> [...]
> +  src = pythonPackages.fetchPypi {
> +    inherit pname version;
> +    sha256 = "0y464rsx5la6bp94z2g0nnkbl4nwfya08abynvifw4c84vs1gr4q";
>    };
> +  native = rustPlatform.buildRustPackage {
> +    name = pname + "-native";
> +    inherit src;
> +    sourceRoot = pname + "-" + version + "/rust";

I'm not sure but I think there's something like `src.name`
