From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-cffi: fix test failures when using clang
Date: Sat, 16 Sep 2017 14:43:20 +0000
Message-ID: <29471.rc139288096@nixpkgs.nixlore.dev>
In-Reply-To: <29471.rc139288067@nixpkgs.nixlore.dev>
References: <29471@nixpkgs.nixlore.dev> <29471.rc139288067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29471#discussion_r139288096
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -13,15 +13,14 @@ if isPyPy then null else buildPythonPackage rec {
>    propagatedBuildInputs = [ libffi pycparser ];
>    buildInputs = [ pytest ];
>  
> -  patchPhase = ''
> -    substituteInPlace testing/cffi0/test_ownlib.py --replace "gcc" "cc"

pretty sure the NIX_CFLAGS_COMPILE attribute also causes a rebuild
