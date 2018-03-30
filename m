From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.mrbob: fix build
Date: Fri, 30 Mar 2018 15:31:25 +0000
Message-ID: <37950.rc178312436@nixpkgs.nixlore.dev>
In-Reply-To: <37950.patch.9215e03e17e1@nixpkgs.nixlore.dev>
References: <37950@nixpkgs.nixlore.dev> <37950.patch.9215e03e17e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37950#discussion_r178312436
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/mrbob/default.nix b/pkgs/development/python-modules/mrbob/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "0.1.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "6737eaf98aaeae85e07ebef844ee5156df2f06a8b28d7c3dcb056f811c588121";
> +  };
> +
> +  buildInputs = [ glibcLocales mock ];

`checkInputs`
