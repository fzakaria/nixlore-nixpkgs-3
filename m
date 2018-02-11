From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] init: pebble-sdk at 4.5
Date: Sun, 11 Feb 2018 08:23:18 +0000
Message-ID: <23445.rc167424843@nixpkgs.nixlore.dev>
In-Reply-To: <23445.patch.fa08276fe4ff@nixpkgs.nixlore.dev>
References: <23445@nixpkgs.nixlore.dev> <23445.patch.fa08276fe4ff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23445#discussion_r167424843
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/mobile/pebblesdk/default.nix b/pkgs/development/mobile/pebblesdk/default.nix
> @@ -0,0 +1,77 @@
> [...]
> +  version = "4.5";
> +
> +  src = fetchurl {
> +    url = "https://s3.amazonaws.com/assets.getpebble.com/pebble-tool/${name}-linux64.tar.bz2";
> +    sha256 = "15yiypx9rnwyzsn4s4z1wmn1naw6mk7dpsiljmw3078ag66z1ca7";
> +  };
> +
> +  pythonEnv = (python27.withPackages (ps: with ps; builtins.attrValues pebble-libs ++

this can go in a `let .. in`
