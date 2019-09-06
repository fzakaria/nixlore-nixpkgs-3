From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xmlroff: 0.6.2 -> 0.6.3
Date: Fri, 06 Sep 2019 08:53:26 +0000
Message-ID: <68172.rc321638902@nixpkgs.nixlore.dev>
In-Reply-To: <68172.patch.34c089e7ce96@nixpkgs.nixlore.dev>
References: <68172@nixpkgs.nixlore.dev> <68172.patch.34c089e7ce96@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68172#discussion_r321638902
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/typesetting/xmlroff/default.nix b/pkgs/tools/typesetting/xmlroff/default.nix
> @@ -1,49 +1,55 @@
> [...]
>      substituteInPlace tools/insert-file-as-string.pl --replace "/usr/bin/perl" "${perl}/bin/perl"
> -    substituteInPlace Makefile --replace "docs" ""
> +    substituteInPlace Makefile --replace "docs" ""  # docs target wants to download from network
>    '';
>  
> -  sourceRoot = "${pname}-${version}/xmlroff/";
> -
> -  patches = [./xmlroff.patch];

That patch should be also removed, right?
