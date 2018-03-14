From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doitlive: init at 3.0.3
Date: Wed, 14 Mar 2018 12:27:21 +0000
Message-ID: <34361.rc174441621@nixpkgs.nixlore.dev>
In-Reply-To: <34361.rc164323793@nixpkgs.nixlore.dev>
References: <34361@nixpkgs.nixlore.dev> <34361.rc164323793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34361#discussion_r174441621
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/doitlive/default.nix b/pkgs/development/python-modules/doitlive/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "19i16ca835rb3gal1sxyvpyilj9a80n6nikf0smlzmxck38x86fj";
> +  };
> +
> +  propagatedBuildInputs = [ click ];
> +
> +  checkInputs = [ ipython ];

Okay, let's keep the tests disabled. Please add a comment that there were too many failures or something like that.
However, tests are nice to have for automatic updates.
