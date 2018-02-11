From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init: pebble-sdk at 4.5
Date: Sun, 11 Feb 2018 08:25:05 +0000
Message-ID: <23445.rc167424910@nixpkgs.nixlore.dev>
In-Reply-To: <23445.patch.11d01aae6628@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev> <23445.patch.11d01aae6628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445#discussion_r167424910
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/pebblesdk/pebble-libs.nix b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
> @@ -0,0 +1,59 @@
> [...]
> +      homepage = "";
> +      license = licenses.mit;
> +      description = "Library for communicating with pebbles over pebble protocol";
> +    };
> +  };
> +
> +  pypkjs = python27Packages.buildPythonPackage {
> +    name = "pypkjs-1.0.6";

The `name` attribute is added by `buildPython*` and should therefore be removed. Use `pname` and `version` instead.
