From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.django_appconf, pythonPackages.django_compressor: fix build
Date: Sun, 16 Jun 2019 20:30:44 +0000
Message-ID: <63226.rc294099093@nixpkgs.nixlore.dev>
In-Reply-To: <63226.rc294098789@nixpkgs.nixlore.dev>
References: <63226@nixpkgs.nixlore.dev> <63226.rc294098789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63226#discussion_r294099093
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/django_appconf/default.nix b/pkgs/development/python-modules/django_appconf/default.nix
> @@ -8,10 +8,11 @@ buildPythonPackage rec {
>      sha256 = "35f13ca4d567f132b960e2cd4c832c2d03cb6543452d34e29b7ba10371ba80e3";
>    };
>  
> -  # No tests in archive
> +  # No tests in pypi archive, 1.0.3 doesn't appear to be present in github repo
> +  # https://github.com/django-compressor/django-appconf/issues/48

Ahh all the other releases are tagged with `v` prefixes, this one's just different. Thanks for checking - will fix.
