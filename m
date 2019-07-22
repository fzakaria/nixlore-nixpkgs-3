From: "smaret" <smaret@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.diofant: init at 0.10.0
Date: Mon, 22 Jul 2019 09:18:39 +0000
Message-ID: <65234.rc305747398@nixpkgs.nixlore.dev>
In-Reply-To: <65234.rc305726935@nixpkgs.nixlore.dev>
References: <65234@nixpkgs.nixlore.dev> <65234.rc305726935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65234#discussion_r305747398
X-GitHub-Login: smaret
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/diofant/default.nix b/pkgs/development/python-modules/diofant/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +, glibcLocales, pytestrunner, setuptools_scm
> +, mpmath, isort, strategies
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "diofant";
> +  version = "0.10.0";
> +

Sorry, I commented on an earlier version of your commit that didn't have the `isPy3k` in it. Yes, `isPy3k` is OK, since we don't have 3 < python < 3.5.
