From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaec: init at 1.0.4; zopfli: include all headers
Date: Sat, 09 May 2020 02:43:24 +0000
Message-ID: <87205.rc422444399@nixpkgs.nixlore.dev>
In-Reply-To: <87205.rc422398537@nixpkgs.nixlore.dev>
References: <87205@nixpkgs.nixlore.dev> <87205.rc422398537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87205#discussion_r422444399
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zopfli/default.nix b/pkgs/tools/compression/zopfli/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      install -Dm444 -t $out/share/doc/zopfli ../README*
> +    cp $src/src/zopfli/*.h $dev/include/

(some of these headers are needed for imagecodecs)
