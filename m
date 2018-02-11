From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init: pebble-sdk at 4.5
Date: Sun, 11 Feb 2018 08:25:45 +0000
Message-ID: <23445.rc167424950@nixpkgs.nixlore.dev>
In-Reply-To: <23445.patch.6329b421693c@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev> <23445.patch.6329b421693c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445#discussion_r167424950
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/python-packages.nix b/pkgs/top-level/python-packages.nix
> @@ -6681,8 +6698,23 @@ in {
>      inherit pythonOlder;
>    };
>  
> +
>    pyphen = callPackage ../development/python-modules/pyphen {};
>  
> +  pypng = buildPythonPackage rec {

We are moving Python expressions out of `pkgs/top-level/python-packages.nix` into `pkgs/development/python-modules/<module>/default.nix`.

Please move the expression there, and call it from `pkgs/top-level/python-packages.nix` using `callPackage ../development/python-modules/<package> { };`.
