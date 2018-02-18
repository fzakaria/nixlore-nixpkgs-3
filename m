From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.requests-unixsocket: init at 0.1.5
Date: Sun, 18 Feb 2018 11:33:49 +0000
Message-ID: <35056.rc168948690@nixpkgs.nixlore.dev>
In-Reply-To: <35056.patch.04c371375537@nixpkgs.nixlore.dev>
References: <35056@nixpkgs.nixlore.dev> <35056.patch.04c371375537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35056#discussion_r168948690
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/requests-unixsocket/default.nix b/pkgs/development/python-modules/requests-unixsocket/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "0k19knydh0fzd7w12lfy18arl1ndwa0zln33vsb37yv1iw9w06x9";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # has unpackaged test dependency pytest-capturelog, should be

Would it be too big an effort to package pytest-capturelog?
