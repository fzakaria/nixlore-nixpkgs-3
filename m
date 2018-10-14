From: "iwinux" <iwinux@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httping: add libintl to buildInputs on Darwin
Date: Sun, 14 Oct 2018 06:21:20 +0000
Message-ID: <48188.rc224981174@nixpkgs.nixlore.dev>
In-Reply-To: <48188.rc224885453@nixpkgs.nixlore.dev>
References: <48188@nixpkgs.nixlore.dev> <48188.rc224885453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48188#discussion_r224981174
X-GitHub-Login: iwinux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/httping/default.nix b/pkgs/tools/networking/httping/default.nix
> @@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
>      sha256 = "1y7sbgkhgadmd93x1zafqc4yp26ssiv16ni5bbi9vmvvdl55m29y";
>    };
>  
> -  buildInputs = [ fftw ncurses openssl ];
> +  buildInputs = [ fftw ncurses openssl ] ++ (with stdenv; lib.optional isDarwin libintl);

@matthewbauer I didn't know that. Thanks!
