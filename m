From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.dkimpy: 0.6.2 -> 0.7.1
Date: Thu, 22 Feb 2018 10:03:46 +0000
Message-ID: <34980.rc169906466@nixpkgs.nixlore.dev>
In-Reply-To: <34980.patch.b8b204f11ec2@nixpkgs.nixlore.dev>
References: <34980@nixpkgs.nixlore.dev> <34980.patch.b8b204f11ec2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34980#discussion_r169906466
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/authres/default.nix b/pkgs/development/python-modules/authres/default.nix
> @@ -0,0 +1,38 @@
> [...]
> +  minorversion = "1";
> +in
> +
> +buildPythonApplication rec {
> +  pname = "authres";
> +  version = "${majorversion}.${minorversion}";
> +
> +  src = fetchurl {

Please use `fetchPypi` if possible
