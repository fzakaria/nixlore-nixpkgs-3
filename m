From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.asciimatics: init at 1.10.0
Date: Mon, 21 Jan 2019 06:08:30 +0000
Message-ID: <54404.rc249332958@nixpkgs.nixlore.dev>
In-Reply-To: <54404.rc249332847@nixpkgs.nixlore.dev>
References: <54404@nixpkgs.nixlore.dev> <54404.rc249332847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54404#discussion_r249332958
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/asciimatics/default.nix b/pkgs/development/python-modules/asciimatics/default.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +  checkInputs = [
> +    mock
> +    nose
> +  ];
> +
> +  meta = with lib; {
> +    description = "Asciimatics is a package to help people create full-screen text UIs (from interactive forms to ASCII animations) on any platform";

Should I remove the `checkInputs` then? Also I notice that `pytestrunner` is actually part of `setup_requires` so that should be in `buildInputs` and not `propagatedBuildInputs` right?
