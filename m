From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.pushover: init at 0.3
Date: Sun, 18 Mar 2018 09:04:01 +0000
Message-ID: <37293.rc175281915@nixpkgs.nixlore.dev>
In-Reply-To: <37293.patch.3336a7b8acb5@nixpkgs.nixlore.dev>
References: <37293@nixpkgs.nixlore.dev> <37293.patch.3336a7b8acb5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37293#discussion_r175281915
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/pushover/default.nix b/pkgs/development/python-modules/pushover/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +    inherit pname version;
> +    sha256 = "0xlghiqd9rsgn7jdhc8v1xh3xspssihrw1vyy85gvjzxa1ah19sk";
> +  };
> +
> +  propagatedBuildInputs = [ requests ];
> +
> +  # checks crash
> +  doCheck = false;

Tests could be run using `python test.py` but they require network access: https://github.com/laprice/pushover/blob/master/test.py
