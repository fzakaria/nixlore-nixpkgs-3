From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: fix CUDA support
Date: Mon, 11 Mar 2019 20:02:52 +0000
Message-ID: <57438.rc264405841@nixpkgs.nixlore.dev>
In-Reply-To: <57438.patch.3f290ebb6684@nixpkgs.nixlore.dev>
References: <57438@nixpkgs.nixlore.dev> <57438.patch.3f290ebb6684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57438#discussion_r264405841
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -79,20 +79,19 @@ in buildPythonPackage rec {
>  
>    nativeBuildInputs = [
>       cmake
> +     numpy.blas

this probably needs to be in both nativeBuildInputs and buildInputs
