From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Isso: init at 0.10.6 (plus dependencies)
Date: Wed, 21 Feb 2018 23:24:40 +0000
Message-ID: <34296.rc169810997@nixpkgs.nixlore.dev>
In-Reply-To: <34296.rc165808483@nixpkgs.nixlore.dev>
References: <34296@nixpkgs.nixlore.dev> <34296.rc165808483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34296#discussion_r169810997
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -5295,6 +5295,25 @@ in {
>      };
>    };
>  
> +  isso = buildPythonPackage rec {

Yes, please create a `default.nix` in `pkgs/servers/isso/`, and remember to use `buildPythonApplication`.
However, `misaka` (latest version) needs to be put in `pkgs/development/python-modules` and called from `python-packages.nix`.
You can then use `overridePytonAttrs` in isso's `default.nix` to specify a custom misaka version.
