From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.regex: fix darwin build
Date: Sat, 10 Mar 2018 10:54:19 +0000
Message-ID: <36742.rc173619053@nixpkgs.nixlore.dev>
In-Reply-To: <36742.patch.d289736defcd@nixpkgs.nixlore.dev>
References: <36742@nixpkgs.nixlore.dev> <36742.patch.d289736defcd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36742#discussion_r173619053
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/regex/default.nix b/pkgs/development/python-modules/regex/default.nix
> @@ -13,11 +13,16 @@ buildPythonPackage rec {
>      sha256 = "2353c0e983c4029caf32016f1dddef623c3117ac282a818468c6d2f5d541698d";
>    };
>  
> +  postCheck = ''
> +    echo "We now run tests ourselves, since the setuptools installer doesn't."
> +    python -c 'import test_regex; test_regex.test_main();'

`${python.interpreter}`
