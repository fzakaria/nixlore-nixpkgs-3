From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.subunit: enable tests
Date: Sun, 09 Feb 2020 12:10:58 +0000
Message-ID: <78877.rc376778683@nixpkgs.nixlore.dev>
In-Reply-To: <78877.patch.c39e4cb61826@nixpkgs.nixlore.dev>
References: <78877@nixpkgs.nixlore.dev> <78877.patch.c39e4cb61826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78877#discussion_r376778683
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/subunit/default.nix b/pkgs/development/python-modules/subunit/default.nix
> @@ -13,6 +13,11 @@ buildPythonPackage {
>    nativeBuildInputs = [ pkgs.pkgconfig ];
>    buildInputs = [ pkgs.check pkgs.cppunit ];
>  
> +  pythonImportsCheck = [ "subunit" ];
> +  checkPhase = ''
> +    python all_tests.py

${python.interpreter}
