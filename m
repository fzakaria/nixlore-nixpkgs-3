From: "aborsu" <aborsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.oauthenticator & dependencies
Date: Mon, 22 Jan 2018 17:13:29 +0000
Message-ID: <34079.rc163005177@nixpkgs.nixlore.dev>
In-Reply-To: <34079.patch.e4718a81bf8b@nixpkgs.nixlore.dev>
References: <34079@nixpkgs.nixlore.dev> <34079.patch.e4718a81bf8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34079#discussion_r163005177
X-GitHub-Login: aborsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/oauthenticator/default.nix b/pkgs/development/python-modules/oauthenticator/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +  };
> +
> +  checkInputs = [  globus-sdk mwoauth codecov flake8 pytest
> +    pytestcov pytest-tornado requests-mock pyjwt ];
> +  
> +  propagatedBuildInputs = [ jupyterhub ];
> +
> +  disabled = pythonOlder "3.4";

I wonder if this would work
`inherit (jupyterhub) disabled`
