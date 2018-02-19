From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mackup: init at 0.8.16
Date: Mon, 19 Feb 2018 10:54:44 +0000
Message-ID: <35163.rc169042063@nixpkgs.nixlore.dev>
In-Reply-To: <35163.patch.a86e3810ca24@nixpkgs.nixlore.dev>
References: <35163@nixpkgs.nixlore.dev> <35163.patch.a86e3810ca24@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35163#discussion_r169042063
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/backup/mackup/default.nix b/pkgs/tools/backup/mackup/default.nix
> @@ -0,0 +1,33 @@
> [...]
> +    name = "mackup-0.8.16";
> +
> +    src = fetchurl {
> +        url = "https://pypi.python.org/packages/e5/3a/e8a422e88dab6f734706a7612adc4715cc44512d48845295ceea7a9fc244/${name}.tar.gz";
> +        sha256 = "0f5cb5srxa3bn7lbfs5rb4iqjs57blzvgypivndy756vsvm9ijrv";
> +    };
> +
> +    "docopt" = python2Packages.buildPythonPackage {

Please put this in `pkgs/development/python-modules` and use `callPackage` in `python-packages.nix`.
