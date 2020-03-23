From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.variants: init at 0.2.0
Date: Mon, 23 Mar 2020 16:58:14 +0000
Message-ID: <83200.rc396605909@nixpkgs.nixlore.dev>
In-Reply-To: <83200.patch.b0ca4602b3dc@nixpkgs.nixlore.dev>
References: <83200@nixpkgs.nixlore.dev> <83200.patch.b0ca4602b3dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83200#discussion_r396605909
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/variants/default.nix b/pkgs/development/python-modules/variants/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version ;
> +    sha256 = "511f75b4cf7483c27e4d86d9accf2b5317267900c166d17636beeed118929b90";
> +  };
> +
> +  propagatedBuildInputs = [
> +    pytestrunner
> +    setuptools_scm

pytestrunner and setuptools_scm should be in nativeBuildInputs, pytest should be in checkInputs
