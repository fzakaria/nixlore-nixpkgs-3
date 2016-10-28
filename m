From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.patch: init at 1.16
Date: Fri, 28 Oct 2016 17:41:58 +0000
Message-ID: <19952.rc85576870@nixpkgs.nixlore.dev>
In-Reply-To: <19952.patch.5d83aaee96ec@nixpkgs.nixlore.dev>
References: <19952@nixpkgs.nixlore.dev> <19952.patch.5d83aaee96ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19952#discussion_r85576870
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -17589,6 +17589,27 @@ in modules // {
> [...]
>    };
>  
> +  patch = buildPythonPackage rec {
> +    name = "${pname}-${version}";
> +    version = "1.16";
> +    pname = "patch";
> +
> +    src = pkgs.fetchurl {

pkgs.fetchzip
