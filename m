From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starship: init at 0.10.1
Date: Sat, 17 Aug 2019 11:20:59 +0000
Message-ID: <66730.rc314943996@nixpkgs.nixlore.dev>
In-Reply-To: <66730.patch.d90a2245d2bf@nixpkgs.nixlore.dev>
References: <66730@nixpkgs.nixlore.dev> <66730.patch.d90a2245d2bf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66730#discussion_r314943996
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/starship/default.nix b/pkgs/tools/misc/starship/default.nix
> @@ -0,0 +1,26 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "starship";
> +    repo = "starship";
> +    rev = "v${version}";
> +    sha256 = "045lq4nsrdssmqbcj0551f2c5qd2rcvhs8gr4p4iniv7s89yz1xl";
> +  };
> +
> +  buildInputs = [ openssl ] ++ stdenv.lib.optional stdenv.isDarwin [ libiconv darwin.apple_sdk.frameworks.Security ];

this will return `[ openssl [ libiconv darwin.apple_sdk.frameworks.Security ]]` as `optional` makes it's input a singleton list.
I think you instead want to use `stdenv.lib.optionals` here
