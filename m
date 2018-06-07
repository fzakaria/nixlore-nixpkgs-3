From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.aws-sam-translator: init at 1.5.4
Date: Thu, 07 Jun 2018 09:13:13 +0000
Message-ID: <41474.rc193678084@nixpkgs.nixlore.dev>
In-Reply-To: <41474.patch.b7a6dbec9c88@nixpkgs.nixlore.dev>
References: <41474@nixpkgs.nixlore.dev> <41474.patch.b7a6dbec9c88@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41474#discussion_r193678084
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
> @@ -0,0 +1,35 @@
> [...]
> +  version = "1.5.4";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "9d8a25e058c78d2cef5c07aec7f98cbc2070dbfc2eb6a2e102a16beafd14e3ca";
> +  };
> +
> +  # Tests are not included in the PyPI package

You may want to use `fetchFromGitHub` in that case.
