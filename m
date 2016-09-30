From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: 1.2.9 -> 1.3.0
Date: Fri, 30 Sep 2016 13:37:47 +0000
Message-ID: <19009.rc81339890@nixpkgs.nixlore.dev>
In-Reply-To: <19009.patch.05001557ca28@nixpkgs.nixlore.dev>
References: <19009@nixpkgs.nixlore.dev> <19009.patch.05001557ca28@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19009#discussion_r81339890
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cpp-ethereum/default.nix b/pkgs/applications/misc/cpp-ethereum/default.nix
> @@ -0,0 +1,86 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ethereum";
> +    repo = "cpp-ethereum";
> +    rev = "62ab9522e58df9f28d2168ea27999a214b16ea96";
> +    sha256 = "1fxgpqhmjhpv0zzs1m3yf9h8mh25dqpa7pmcfy7f9qiqpfdr4zq9";
> +  };
> +
> +  cmakeFlags = with stdenv.lib; concatStringsSep " " ([ "-DCMAKE_BUILD_TYPE=Release" ] ++ extraCmakeFlags);

I know this was like this already, but it's strictly unnecessary to concatenate these values, lists are normalized by Nix before being passed to the builder via the environment.
