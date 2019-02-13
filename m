From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] pythonPackages.aplpy: init at 2.0.3
Date: Wed, 13 Feb 2019 15:54:37 +0000
Message-ID: <55711.rc256459852@nixpkgs.nixlore.dev>
In-Reply-To: <55711.rc256454501@nixpkgs.nixlore.dev>
References: <55711@nixpkgs.nixlore.dev> <55711.rc256454501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55711#discussion_r256459852
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/reproject/default.nix b/pkgs/development/python-modules/reproject/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, scipy
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "reproject";
> +  version = "0.4";
> +
> +  doCheck = false; # the tests requires several pytest plugins that are not in nixpkgs

`pytest-astropy` and its dependencies (`pytest-doctestplus`, `pytest-remotedata`, `pytest-openfiles` and `pytest-arraydiff`).
