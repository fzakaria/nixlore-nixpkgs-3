From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipenv: 2018.5.18 -> 2018.7.1
Date: Thu, 19 Jul 2018 17:23:08 +0000
Message-ID: <43823.rc203808033@nixpkgs.nixlore.dev>
In-Reply-To: <43823.patch.e06ecf6824b7@nixpkgs.nixlore.dev>
References: <43823@nixpkgs.nixlore.dev> <43823.patch.e06ecf6824b7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43823#discussion_r203808033
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hypothesis/default.nix b/pkgs/development/python-modules/hypothesis/default.nix
> @@ -9,28 +9,19 @@ buildPythonPackage rec {
> [...]
>    # If you need these, you can just add them to your environment.
>  
> -  version = "3.45.2";
> +  version = "3.66.2";
>    pname = "hypothesis";
>  
> -  # Upstream prefers github tarballs
> -  src = fetchFromGitHub {

this should remain `fetchFromGitHub` because upstream doesn't include tests in their tarball
