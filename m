From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] pythonPackages.nipype: 0.10.0 -> 0.14.0
Date: Tue, 16 Jan 2018 08:56:07 +0000
Message-ID: <33916.rc161691846@nixpkgs.nixlore.dev>
In-Reply-To: <33916.patch.5a6148f8b47b@nixpkgs.nixlore.dev>
References: <33916@nixpkgs.nixlore.dev> <33916.patch.5a6148f8b47b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33916#discussion_r161691846
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -11387,34 +11392,43 @@ in {
> [...]
>      src = pkgs.fetchurl {
>        url = "mirror://pypi/n/nipype/${name}.tar.gz";
> -      sha256 = "7fb143cd4d05f18db1cb7f0b83dba13d3dcf55b4eb3d16df08c97033ccae507b";
> +      sha256 = "0airdrh93vwmbfkqxp5cqfzm0zzqcvjnvphv3zhg197y39xxpl1k";
>      };
>  
> -    # Tests fail due to getcwd returning ENOENT???
> +    # Fails in testing, "no such file or directory: which"

Have you tried adding the `which` package?
