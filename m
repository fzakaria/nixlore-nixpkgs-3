From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [RDY] pythonPackages.configobj: enable tests
Date: Thu, 10 May 2018 17:19:55 +0000
Message-ID: <40231.rc187397653@nixpkgs.nixlore.dev>
In-Reply-To: <40231.patch.eb2ba8ac0d86@nixpkgs.nixlore.dev>
References: <40231@nixpkgs.nixlore.dev> <40231.patch.eb2ba8ac0d86@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40231#discussion_r187397653
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/configobj/default.nix b/pkgs/development/python-modules/configobj/default.nix
> @@ -1,19 +1,29 @@
> [...]
>  buildPythonPackage rec {
>    pname = "configobj";
>    version = "5.0.6";
>  
> -  src = fetchPypi {
> -    inherit pname version;
> -    sha256 = "00h9rcmws03xvdlfni11yb60bz3kxfvsj6dg6nrpzj71f03nbxd2";
> +  src = fetchFromGitHub {

You might want to add a comment on why you're fetching from GitHub.
