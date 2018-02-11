From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init: pebble-sdk at 4.5
Date: Sun, 11 Feb 2018 08:24:49 +0000
Message-ID: <23445.rc167424902@nixpkgs.nixlore.dev>
In-Reply-To: <23445.patch.11d01aae6628@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev> <23445.patch.11d01aae6628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445#discussion_r167424902
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/pebblesdk/pebble-libs.nix b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
> @@ -0,0 +1,59 @@
> [...]
> +    pname = "libpebble2";
> +    version = "0.0.26";
> +    src = python27Packages.fetchPypi {
> +      inherit pname version;
> +      sha256 = "16n69xxma7k8mhl8birdwa0fsqvf902g08s80mjb477s4dcxrvaz";
> +    };
> +
> +    # Tries and fails to pull in pytest-mock

We have that test dependency, it can be added to `checkInputs`
