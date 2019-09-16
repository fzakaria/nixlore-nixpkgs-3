From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maestral: 0.2.6 -> 0.4.0
Date: Mon, 16 Sep 2019 04:49:40 +0000
Message-ID: <68478.rc324509535@nixpkgs.nixlore.dev>
In-Reply-To: <68478.patch.04a0b11c9b7b@nixpkgs.nixlore.dev>
References: <68478@nixpkgs.nixlore.dev> <68478.patch.04a0b11c9b7b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68478#discussion_r324509535
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/python-modules/keyring/default.nix b/pkgs/development/python-modules/keyring/default.nix
> @@ -1,27 +1,24 @@
> [...]
>    };
>  
>    nativeBuildInputs = [ setuptools_scm ];
>  
>    checkInputs = [ pytest pytest-flake8 ];
>  
> -  propagatedBuildInputs = [ entrypoints ] ++ stdenv.lib.optional stdenv.isLinux secretstorage;
> +  propagatedBuildInputs = [ dbus-python entrypoints ] ++ stdenv.lib.optional stdenv.isLinux secretstorage;

The dependency relationship here is confusing
* https://github.com/jaraco/keyring/blob/7f87079734910dd26cd53bea9dd17049d4dd39dc/README.rst#linux

It uses secretstorage which uses `jeepney` but it's documented that we need `dbus-python` as well?
From reading https://github.com/jaraco/keyring/blob/8f88733d8b8a2a5f76d73b7f76e7aac72507591b/CHANGES.rst#921 it seems that maybe this is an artifact from the `python 2.7` implementation where `keyring` needed `dbus-python`. And this package can't support python 2.7 because it uses secretstorage.
