From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Thu, 26 Sep 2019 00:43:37 +0000
Message-ID: <53416.rc328395139@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r293432647@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r293432647@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r328395139
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-storages/default.nix b/pkgs/development/python-modules/django-storages/default.nix
> @@ -0,0 +1,25 @@
> [...]
> +  version = "1.7.2";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "01xq232h321716r08rari9payas7fsiwwr5q6zgcrlwkckwxxczk";
> +  };
> +
> +  buildInputs = [ django ];

This should be `propagateBuildInputs`
* https://github.com/jschneier/django-storages/blob/master/setup.py#L16
