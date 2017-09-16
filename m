From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-cffi: fix test failures when using clang
Date: Sat, 16 Sep 2017 14:41:52 +0000
Message-ID: <29471.rc139288067@nixpkgs.nixlore.dev>
In-Reply-To: <29471.patch.35649750c3dd@nixpkgs.nixlore.dev>
References: <29471@nixpkgs.nixlore.dev> <29471.patch.35649750c3dd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29471#discussion_r139288067
X-GitHub-Login: FRidh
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

ohh, only see just now that this is removed. Not so sure about that. Will also cause quite a rebuild.
