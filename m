From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] termtosvg: init at 0.3.0
Date: Thu, 05 Jul 2018 21:53:59 +0000
Message-ID: <43069.rc200500416@nixpkgs.nixlore.dev>
In-Reply-To: <43069@nixpkgs.nixlore.dev>
References: <43069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43069#discussion_r200500416
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/termtosvg/default.nix b/pkgs/development/python-modules/termtosvg/default.nix
> @@ -0,0 +1,29 @@
> +{ lib, buildPythonPackage, fetchFromGitHub, svgwrite, pyte, mock, unittest2, isPy3k }:
> +
> +buildPythonPackage rec {
> +  pname = "termtosvg";
> +  version = "0.3.0";
> +
> +  # tests broken on Python 2, standalone app that should be fine with Python 3
> +  disable = !isPy3k;

If you use `buildPythonApplication` above, you can use `python3` as input and get rid of this.
