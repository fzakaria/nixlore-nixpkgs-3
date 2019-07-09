From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] django-ranged-response: init at 0.2.0
Date: Tue, 09 Jul 2019 20:26:59 +0000
Message-ID: <64521.rc301778498@nixpkgs.nixlore.dev>
In-Reply-To: <64521.patch.cc3585554e3c@nixpkgs.nixlore.dev>
References: <64521@nixpkgs.nixlore.dev> <64521.patch.cc3585554e3c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64521#discussion_r301778498
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-ranged-response/default.nix b/pkgs/development/python-modules/django-ranged-response/default.nix
> @@ -0,0 +1,22 @@
> [...]
> +  version = "0.2.0";
> +
> +  src = fetchPypi {
> +    inherit pname version;
> +    sha256 = "11gr3jpmb5rvg3scv026kjwwkmnxwivgq5ypxadnnc9p58szy7zp";
> +  };
> +
> +  doCheck = false;

Generally if we're disabling the tests, we will leave a reason in a comment. In this case it would be "tests not included in pypi package, github source is not up to date with 0.2.0" (yes, I've checked: https://github.com/wearespindle/django-ranged-fileresponse/issues/10)
