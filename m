From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elmPackages: elm-format GHC 8.8.1 patch
Date: Tue, 22 Oct 2019 12:50:54 +0000
Message-ID: <71583.rc337495397@nixpkgs.nixlore.dev>
In-Reply-To: <71583.patch.148d4a214a1a@nixpkgs.nixlore.dev>
References: <71583@nixpkgs.nixlore.dev> <71583.patch.148d4a214a1a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/71583#discussion_r337495397
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
> @@ -27,9 +27,23 @@ let
> [...]
> -            #elm-format = justStaticExecutables (doJailbreak (self.callPackage ./packages/elm-format.nix {}));
> +            elm-format = justStaticExecutables (overrideCabal (self.callPackage ./packages/elm-format.nix {}) (drv: {
> +              # GHC 8.8.1 support
> +              # https://github.com/avh4/elm-format/pull/640
> +              patches = [(
> +                fetchpatch {
> +                  url = "https://github.com/turboMaCk/elm-format/commit/4f4abdc7117ed6ce3335f6cf39b6495b48067b7c.patch";
> +                  sha256 = "052s9shxz92p25xgw8rmgzbhwxq9b8jdp16ng563sb3h00m64fm0";

@domenkozar sorry for stupid question but what are you using to prefetch patches like this? I think this hash might be wrong as on my other machine it says this should be `1zqk6q6w0ph12mnwffgwzf4h1hcgqg0v09ws9q2g5bg2riq4rvd9`.
