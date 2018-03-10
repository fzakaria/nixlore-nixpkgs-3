From: "knedlsepp" <knedlsepp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.regex: fix darwin build
Date: Sat, 10 Mar 2018 17:11:21 +0000
Message-ID: <36742.rc173627945@nixpkgs.nixlore.dev>
In-Reply-To: <36742.rc173619053@nixpkgs.nixlore.dev>
References: <36742@nixpkgs.nixlore.dev> <36742.rc173619053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36742#discussion_r173627945
X-GitHub-Login: knedlsepp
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

Just tried to fix this, but it seems the python attribute is not in scope. (undefined variable 'python'). Should python be included in the parameter list?
