From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Tifffile
Date: Wed, 30 Oct 2019 17:38:58 +0000
Message-ID: <62755.rc340763126@nixpkgs.nixlore.dev>
In-Reply-To: <62755.patch.00d6f3b77af2@nixpkgs.nixlore.dev>
References: <62755@nixpkgs.nixlore.dev> <62755.patch.00d6f3b77af2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/62755#discussion_r340763126
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/tifffile/default.nix b/pkgs/development/python-modules/tifffile/default.nix
> @@ -23,11 +24,12 @@ buildPythonPackage rec {
> [...]
> -    ++ lib.optional isPy27 [ futures enum34 pathlib ];
> +    ++ lib.optional isPy27 [ futures enum34 pathlib ]
> +    ++ lib.optional isPy3k [ imagecodecs-lite ];
>  
>    meta = with lib; {
>      description = "Read and write image data from and to TIFF files.";
> -    homepage = https://www.lfd.uci.edu/~gohlke/;
> +    homepage = "https://www.lfd.uci.edu/~gohlke/";

unnecessary change, undo this
