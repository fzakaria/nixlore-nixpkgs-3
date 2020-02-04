From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urweb: Fix icu headers include path
Date: Tue, 04 Feb 2020 15:18:38 +0000
Message-ID: <79219.rc374733949@nixpkgs.nixlore.dev>
In-Reply-To: <79219.patch.4e695936081e@nixpkgs.nixlore.dev>
References: <79219@nixpkgs.nixlore.dev> <79219.patch.4e695936081e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79219#discussion_r374733949
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/urweb/default.nix b/pkgs/development/compilers/urweb/default.nix
> @@ -11,7 +11,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1cl0x0sy7w1lazszc8q06q3wx0x0rczxh27vimrsw54s6s9y096s";
>    };
>  
> -  buildInputs = [ openssl mlton libmysqlclient postgresql sqlite icu ];
> +  buildInputs = [ openssl mlton libmysqlclient postgresql sqlite icu.dev ];

Is this necessary? I thought `buildInputs` already pick up all relevant outputs.
