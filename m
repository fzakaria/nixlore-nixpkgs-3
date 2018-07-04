From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.keyutils: fix build
Date: Wed, 04 Jul 2018 08:49:23 +0000
Message-ID: <42950.rc200052956@nixpkgs.nixlore.dev>
In-Reply-To: <42950.patch.7703bd9edbb9@nixpkgs.nixlore.dev>
References: <42950@nixpkgs.nixlore.dev> <42950.patch.7703bd9edbb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42950#discussion_r200052956
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyutils/default.nix b/pkgs/development/python-modules/keyutils/default.nix
> @@ -1,17 +1,18 @@
> [...]
>  buildPythonPackage rec {
>    pname = "keyutils";
>    version = "0.5";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "0dskys71vkn59vlsfs1ljli0qnzk7b10iv4pawxawnk2hvyjrf10";
> +  src = fetchFromGitHub {

Please add a comment why GitHub is used.
