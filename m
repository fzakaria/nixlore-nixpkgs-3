From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.django-anymail: init at 6.1.0
Date: Sun, 11 Aug 2019 17:19:23 +0000
Message-ID: <66350.rc312747563@nixpkgs.nixlore.dev>
In-Reply-To: <66350.patch.43b6ae2bbffa@nixpkgs.nixlore.dev>
References: <66350@nixpkgs.nixlore.dev> <66350.patch.43b6ae2bbffa@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66350#discussion_r312747563
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django-anymail/default.nix b/pkgs/development/python-modules/django-anymail/default.nix
> @@ -0,0 +1,37 @@
> [...]
> +  ];
> +
> +  doCheck = false;
> +
> +  # this package allows multiple email backends
> +  # but each of those backends depends on a python package
> +  # which are currently missing from the repositories
> +  # only mailgun works by default

We certainly have `boto3` which will enable SES.
