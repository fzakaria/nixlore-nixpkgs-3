From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] httping: add libintl to buildInputs on Darwin
Date: Fri, 12 Oct 2018 18:58:23 +0000
Message-ID: <48188.rc224885453@nixpkgs.nixlore.dev>
In-Reply-To: <48188.patch.acc43c2e495b@nixpkgs.nixlore.dev>
References: <48188@nixpkgs.nixlore.dev> <48188.patch.acc43c2e495b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/48188#discussion_r224885453
X-GitHub-Login: matthewbauer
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

Since libintl is null on Glibc Linux, you don't need the lib.optional part. It can just be listed a build inputs. As a plus, this makes your changes compatible with other libcs that don't come with libintl like Musl!
