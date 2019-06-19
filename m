From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pythonPackages.channels_redis: init at 2.4.0
Date: Wed, 19 Jun 2019 22:36:02 +0000
Message-ID: <63537.rc295551435@nixpkgs.nixlore.dev>
In-Reply-To: <63537.patch.c004ea685ac9@nixpkgs.nixlore.dev>
References: <63537@nixpkgs.nixlore.dev> <63537.patch.c004ea685ac9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63537#discussion_r295551435
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/hiredis-py/default.nix b/pkgs/development/python-modules/hiredis-py/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +, buildPythonPackage
> +}:
> +buildPythonPackage {
> +
> +  pname = "hiredis-py";
> +  version = "1.0.0";
> +
> +  src = fetchurl {

please use `fetchPypi` over fetchurl when getting pypi packages.
