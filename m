From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lib: add fake hashes
Date: Thu, 10 Jan 2019 13:30:36 +0000
Message-ID: <53754.rc246757784@nixpkgs.nixlore.dev>
In-Reply-To: <53754@nixpkgs.nixlore.dev>
References: <53754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53754#discussion_r246757784
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/trivial.nix b/lib/trivial.nix
> @@ -294,4 +294,11 @@ rec {
> [...]
>      (f ? __functor && isFunction (f.__functor f));
> +
> +  # Etalon fake hashes. Can be used as hash placeholders, when computing hash
> +  # ahead isn't trivial
> +  # Generated with `echo|XXXSum`
> +  fakeMd5 = "68b329da9893e34099c7d8ad5cb9c940";
> +  fakeSha256 = "01ba4719c80b6fe911b091a7c05124b64eeece964e09c058ef8f9805daca546b";
> +  fakeSha512 = "be688838ca8686e5c90689bf2ab585cef1137c999b48c70b92f67a5c34dc15697b5d11c982ed6d71be1e1e7f7b4e0733884aa97c3f7a339a8ed03577cf74be09";

How about just 0s?
