From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Sat, 07 Sep 2019 14:02:48 +0000
Message-ID: <53416.rc321970243@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r285173050@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r285173050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r321970243
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-auth-ldap/default.nix b/pkgs/development/python-modules/django-auth-ldap/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +  version = "1.7.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "72848b3b036d299114be3c6ef38b12f83f6cf1cf1696c5f92e06fe45a1b8e27b";
> +  };
> +
> +  buildInputs = [ ldap django_2_2 ];

python packages need to be added as `propagatedBuildInputs`
