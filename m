From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] python-modules: fix httpbin by adding all the deps
Date: Sat, 20 Jan 2018 10:41:45 +0000
Message-ID: <33615.rc162779676@nixpkgs.nixlore.dev>
In-Reply-To: <33615.rc162723542@nixpkgs.nixlore.dev>
References: <33615@nixpkgs.nixlore.dev> <33615.rc162723542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33615#discussion_r162779676
X-GitHub-Login: FRidh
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

Actually, in `python-packages.nix` we do not follow those guidelines, but instead stick to the canonical PyPI names, or the normalized names (https://www.python.org/dev/peps/pep-0503/#normalized-names)
