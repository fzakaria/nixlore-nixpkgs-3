From: "maxxk" <maxxk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.pyfribidi: fix build
Date: Sun, 23 Feb 2020 07:26:44 +0000
Message-ID: <80838.rc382971896@nixpkgs.nixlore.dev>
In-Reply-To: <80838.rc382950979@nixpkgs.nixlore.dev>
References: <80838@nixpkgs.nixlore.dev> <80838.rc382950979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/80838#discussion_r382971896
X-GitHub-Login: maxxk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pyfribidi/default.nix b/pkgs/development/python-modules/pyfribidi/default.nix
> @@ -1,21 +1,23 @@
> [...]
> +, six
>  }:
>  
>  buildPythonPackage rec {
>    version = "0.12.0";
>    pname = "pyfribidi";
> -  disabled = isPy3k || isPyPy;
> +  disabled = isPyPy;

Thank you! In this case build log looks like there is a single, easy to fix error. Maybe small patch will be enough.
