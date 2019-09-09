From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] funkwhale: init at 0.20.0
Date: Mon, 09 Sep 2019 09:23:47 +0000
Message-ID: <53416.rc322143104@nixpkgs.nixlore.dev>
In-Reply-To: <53416.r285378231@nixpkgs.nixlore.dev>
References: <53416@nixpkgs.nixlore.dev> <53416.r285378231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53416#discussion_r322143104
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/unicode-slugify/default.nix b/pkgs/development/python-modules/unicode-slugify/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +, unidecode
> +}:
> +
> +buildPythonPackage rec {
> +  pname = "unicode-slugify";
> +  version = "0.1.3";
> +
> +  propagatedBuildInputs = [ unidecode ];

six should be here https://github.com/mozilla/unicode-slugify/blob/master/setup.py#L22
