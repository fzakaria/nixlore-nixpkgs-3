From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] platformio: 3.4.1 -> 3.5.0
Date: Wed, 03 Jan 2018 13:20:22 +0000
Message-ID: <33367.rc159422956@nixpkgs.nixlore.dev>
In-Reply-To: <33367.r86366833@nixpkgs.nixlore.dev>
References: <33367@nixpkgs.nixlore.dev> <33367.r86366833@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33367#discussion_r159422956
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/arrow/default.nix b/pkgs/development/python-modules/arrow/default.nix
> @@ -16,7 +16,7 @@ buildPythonPackage rec {
>    '';
>  
>    checkInputs = [ nose chai simplejson ];
> -  propagatedBuildInputs = [ dateutil backports_functools_lru_cache ];
> +  propagatedBuildInputs = [ dateutil backports_functools_lru_cache_121 ];

I would rather patch the line `install_requires.append('backports.functools_lru_cache==1.2.1')` from `setup.py` to read `install_requires.append('backports.functools_lru_cache>=1.2.1')`.
