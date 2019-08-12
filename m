From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-anymail: init at 6.1.0
Date: Mon, 12 Aug 2019 23:25:59 +0000
Message-ID: <66350.rc313168773@nixpkgs.nixlore.dev>
In-Reply-To: <66350.rc313140717@nixpkgs.nixlore.dev>
References: <66350@nixpkgs.nixlore.dev> <66350.rc313140717@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66350#discussion_r313168773
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  propagatedBuildInputs = [
> +    six
> +    requests
> +    django
> +    boto3
> +  ];
> +
> +  doCheck = false;

A trick you can often follow if you're having trouble with tests is to look at what their CI does. `.travis.yml` and `appveyor.yml` are a goldmine.
