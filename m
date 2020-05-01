From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gzip: add setup-hook to stop gzip from adding timestamps to headers
Date: Fri, 01 May 2020 20:24:55 +0000
Message-ID: <86493.rc418722298@nixpkgs.nixlore.dev>
In-Reply-To: <86493.rc418717221@nixpkgs.nixlore.dev>
References: <86493@nixpkgs.nixlore.dev> <86493.rc418717221@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86493#discussion_r418722298
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/gzip/default.nix b/pkgs/tools/compression/gzip/default.nix
> @@ -26,6 +26,12 @@ stdenv.mkDerivation rec {
>      }' $out/bin/*
>    '';
>  
> +  # set GZIP env variable to "-n" to stop gzip from adding timestamps
> +  # to archive headers: https://github.com/NixOS/nixpkgs/issues/86348
> +  setupHook = writeText "setup-hook" ''

Fixed in adf6fe482190632345a8fe5190842880eace4840
