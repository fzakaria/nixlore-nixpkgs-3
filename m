From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urweb: Fix icu headers include path
Date: Tue, 04 Feb 2020 21:34:50 +0000
Message-ID: <79219.rc374935801@nixpkgs.nixlore.dev>
In-Reply-To: <79219.rc374733949@nixpkgs.nixlore.dev>
References: <79219@nixpkgs.nixlore.dev> <79219.rc374733949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/79219#discussion_r374935801
X-GitHub-Login: turboMaCk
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

this change won't be necessary though using `.dev` on the other line is https://github.com/NixOS/nixpkgs/pull/79219/files#diff-cb0ea61e5234748808950ee5ba2112f1R26. I can revert this line back if you want.
