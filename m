From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] highlight: Add support for darwin, suspecting needs gcc
Date: Thu, 02 Mar 2017 22:42:43 +0000
Message-ID: <23407.rc104049077@nixpkgs.nixlore.dev>
In-Reply-To: <23407.patch.44e654bb0645@nixpkgs.nixlore.dev>
References: <23407@nixpkgs.nixlore.dev> <23407.patch.44e654bb0645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23407#discussion_r104049077
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/text/highlight/default.nix b/pkgs/tools/text/highlight/default.nix
> @@ -9,7 +9,7 @@ stdenv.mkDerivation rec {
>      sha256 = "8a14b49f5e0c07daa9f40b4ce674baa00bb20061079473a5d386656f6d236d05";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> +  nativeBuildInputs = [ pkgconfig ] ++ stdenv.lib.optionals stdenv.isDarwin [ gcc ];

`stdenv.lib.optional stdenv.isDarwin gcc` 😀
