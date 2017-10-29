From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-cffi: fix clang build
Date: Sun, 29 Oct 2017 09:04:38 +0000
Message-ID: <30913.rc147574644@nixpkgs.nixlore.dev>
In-Reply-To: <30913.rc147574637@nixpkgs.nixlore.dev>
References: <30913@nixpkgs.nixlore.dev> <30913.rc147574637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30913#discussion_r147574644
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/cffi/default.nix b/pkgs/development/python-modules/cffi/default.nix
> @@ -10,13 +10,15 @@ if isPyPy then null else buildPythonPackage rec {
>      sha256 = "ab87dd91c0c4073758d07334c1e5f712ce8fe48f007b86f8238773963ee700a6";
>    };
>  
> +  patches = stdenv.lib.optional isPy27 ./clang.patch;

Use stdenv.lib.optionals stdenv.cc.isClang ?
