From: "artuuge" <artuuge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cpp_ethereum: 1.2.9 -> 1.3.0
Date: Thu, 29 Sep 2016 16:27:26 +0000
Message-ID: <19009.rc81177735@nixpkgs.nixlore.dev>
In-Reply-To: <19009.rc81111868@nixpkgs.nixlore.dev>
References: <19009@nixpkgs.nixlore.dev> <19009.rc81111868@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19009#discussion_r81177735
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

It is marked as broken in #19040 because of security issues.
The problem is mentioned here: https://lwn.net/Vulnerabilities/683992/
The current version of cryptopp on NixOS is 5.6.2, while the latest one is 5.6.4: https://www.cryptopp.com/
