From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libuv: fix darwin sandbox build
Date: Mon, 15 Apr 2019 19:42:25 +0000
Message-ID: <59624.rc275515639@nixpkgs.nixlore.dev>
In-Reply-To: <59624.rc275510472@nixpkgs.nixlore.dev>
References: <59624@nixpkgs.nixlore.dev> <59624.rc275510472@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59624#discussion_r275515639
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libuv/default.nix b/pkgs/development/libraries/libuv/default.nix
> @@ -55,6 +59,9 @@ stdenv.mkDerivation rec {
>  
>    doCheck = true;
>  
> +  # Some of the tests use localhost networking.
> +  __darwinAllowLocalNetworking = true;

Unlike on linux localhost networking is not isolated by default so I think this is a good thing. I'll probably have to revisit the sandboxing rules at some point so we could remove the option then, but so far this has not been prevalent enough to be necessary IMHO.
