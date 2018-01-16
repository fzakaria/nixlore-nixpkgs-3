From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.progressbar2: init at 3.12.0
Date: Tue, 16 Jan 2018 23:59:07 +0000
Message-ID: <33920.rc161923159@nixpkgs.nixlore.dev>
In-Reply-To: <33920.patch.f4508a0adfe8@nixpkgs.nixlore.dev>
References: <33920@nixpkgs.nixlore.dev> <33920.patch.f4508a0adfe8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33920#discussion_r161923159
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/progressbar2/default.nix b/pkgs/development/python-modules/progressbar2/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +, buildPythonPackage
> +, fetchPypi
> +, pytest
> +, python-utils
> +}:
> +
> +buildPythonPackage (rec {
> +  name = "${pname}-${version}";

No need for `name`. Will be derived from `pname` and `version`.
Also, you can leave out `(` and `)`.
