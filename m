From: "dnaq" <dnaq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pytorch: fix CUDA support
Date: Tue, 12 Mar 2019 07:14:51 +0000
Message-ID: <57438.rc264544810@nixpkgs.nixlore.dev>
In-Reply-To: <57438.rc264405841@nixpkgs.nixlore.dev>
References: <57438@nixpkgs.nixlore.dev> <57438.rc264405841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57438#discussion_r264544810
X-GitHub-Login: dnaq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pytorch/default.nix b/pkgs/development/python-modules/pytorch/default.nix
> @@ -79,20 +79,19 @@ in buildPythonPackage rec {
>  
>    nativeBuildInputs = [
>       cmake
> +     numpy.blas

To be honest I don’t really know what packages need to be in buldInputs, nativeBuildInputs or propagatedBuildInputs. This is just something that builds and solves my immediate need. I’d be happy to modify it as needed, but given that each build of pytorch takes a couple of hours I don’t really have the time for a lot of trial and error.
