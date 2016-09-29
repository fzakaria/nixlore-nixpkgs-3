From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: 1.2.9 -> 1.3.0
Date: Thu, 29 Sep 2016 14:33:41 +0000
Message-ID: <19009.rc81150613@nixpkgs.nixlore.dev>
In-Reply-To: <19009.rc81111868@nixpkgs.nixlore.dev>
References: <19009@nixpkgs.nixlore.dev> <19009.rc81111868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19009#discussion_r81150613
X-GitHub-Login: artuuge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/cpp-ethereum/default.nix b/pkgs/applications/misc/cpp-ethereum/default.nix
> @@ -0,0 +1,89 @@
> [...]
> +  src = fetchFromGitHub {
> +    owner = "ethereum";
> +    repo = "cpp-ethereum";
> +    rev = "62ab9522e58df9f28d2168ea27999a214b16ea96";
> +    sha256 = "1fxgpqhmjhpv0zzs1m3yf9h8mh25dqpa7pmcfy7f9qiqpfdr4zq9";
> +  };
> +
> +  cmakeFlags = with stdenv.lib; concatStringsSep " " (flatten [

Okay, this is now fixed. There is another small new problem: the package `cryptopp` has been marked as broken, so one needs to set `{ allowBroken = true; }` in the configuration file to build `cpp_ethereum`.
