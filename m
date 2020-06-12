From: "mamueller" <mamueller@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] netcdf4:init at 1.5.1.2
Date: Fri, 12 Jun 2020 10:27:52 +0000
Message-ID: <67338.rc439337950@nixpkgs.nixlore.dev>
In-Reply-To: <67338.rc438972778@nixpkgs.nixlore.dev>
References: <67338@nixpkgs.nixlore.dev> <67338.rc438972778@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67338#discussion_r439337950
X-GitHub-Login: mamueller
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/netcdf4/default.nix b/pkgs/development/python-modules/netcdf4/default.nix
> @@ -26,21 +39,30 @@ buildPythonPackage rec {
> [...]
> -  HDF5_DIR = lib.getDev hdf5;
> -  NETCDF4_DIR=netcdf;
> -  CURL_DIR=curl.dev;
> -  JPEG_DIR=libjpeg.dev;
> +  HDF5_DIR= lib.getDev hdf5;
> +  NETCDF4_DIR="${netcdf}";
> +  CURL_DIR="${curl.dev}";
> +  JPEG_DIR="${libjpeg.dev}";

Thanks for your time. I learned a bit about nix (I can now use inherit properly ;-) and also see the point of lib.optionals..)
I have committed all the suggestions and added the remaining outdated ones manually.
I have some remaining questions:

1. I am sorry for having created such a lot of style problems.
   Is there a linter (or at least a style guide)?
   I am using vim with vim-nix 
   For python code I use the python language server integration which is very verbose
   Is there something similar available for nix?
2. I am a bit unsure about the workflow used to deal with pull requests. 
( I normally work in a very small group at a research institute where 99.999 % of git usage consists of pull and push and even branches are an exception..., so we are not very professional users..)
 I know what rebasing means and did it twice already for this branch, but  I do not know for instance if you would prefer my (many tiny) commits to be squashed into one or if I would make things harder by it...)
So any suggestions about using git professionally are also welcome.

Thanks again.
