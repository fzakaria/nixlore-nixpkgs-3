From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] x265: 2.9 -> 3.0
Date: Fri, 24 May 2019 18:00:37 +0000
Message-ID: <61103.rc287462209@nixpkgs.nixlore.dev>
In-Reply-To: <61103.r241860386@nixpkgs.nixlore.dev>
References: <61103@nixpkgs.nixlore.dev> <61103.r241860386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61103#discussion_r287462209
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/x265/default.nix b/pkgs/development/libraries/x265/default.nix
> @@ -67,7 +54,9 @@ stdenv.mkDerivation rec {
>      rm $out/lib/*.a
>    '';
>  
> -  nativeBuildInputs = [ cmake yasm ];
> +  nativeBuildInputs = [ cmake nasm
> +  ] ++ stdenv.lib.optional numaSupport numactl;

(nitpick)
Slightly unusual style. I guess you can keep all of it on a single line
