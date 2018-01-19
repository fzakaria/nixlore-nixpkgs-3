From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python-modules: fix httpbin by adding all the deps
Date: Fri, 19 Jan 2018 20:23:07 +0000
Message-ID: <33615.rc162723542@nixpkgs.nixlore.dev>
In-Reply-To: <33615.patch.e62afc294c8b@nixpkgs.nixlore.dev>
References: <33615@nixpkgs.nixlore.dev> <33615.patch.e62afc294c8b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33615#discussion_r162723542
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -8035,12 +8037,16 @@ in {
> [...]
> +
>    flask-compress = callPackage ../development/python-modules/flask-compress { };
>  
>    flask-cors = callPackage ../development/python-modules/flask-cors { };
>  
>    flask_elastic = callPackage ../development/python-modules/flask-elastic { };
>  
> +  flask_limiter = callPackage ../development/python-modules/flask-limiter { };

Since the canonical PyPI names of the new packages are Flask-Common and Flask-Limiter, and the manual says not to convert hyphens to underscores (https://nixos.org/nixpkgs/manual/#sec-package-naming), could you use hyphenated names?
