From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spectral-cube: init at 0.4.2
Date: Mon, 28 May 2018 11:38:24 +0000
Message-ID: <41168.rc191184641@nixpkgs.nixlore.dev>
In-Reply-To: <41168.rc191180003@nixpkgs.nixlore.dev>
References: <41168@nixpkgs.nixlore.dev> <41168.rc191180003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41168#discussion_r191184641
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/radio_beam/default.nix b/pkgs/development/python-modules/radio_beam/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, buildPythonPackage
> +, astropy }:
> +
> +buildPythonPackage rec {
> +  pname = "radio_beam";
> +  version = "0.2";
> +
> +  doCheck = false;

The tests require several `pytest` plugins that are not in `nixpkgs`. I've added a comment in the expressions.
