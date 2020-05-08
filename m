From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libaec: init at 1.0.4; zopfli: include all headers
Date: Fri, 08 May 2020 22:09:49 +0000
Message-ID: <87205.rc422398537@nixpkgs.nixlore.dev>
In-Reply-To: <87205.patch.fd22984bbb50@nixpkgs.nixlore.dev>
References: <87205@nixpkgs.nixlore.dev> <87205.patch.fd22984bbb50@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87205#discussion_r422398537
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/compression/zopfli/default.nix b/pkgs/tools/compression/zopfli/default.nix
> @@ -19,6 +19,7 @@ stdenv.mkDerivation rec {
>  
>    postInstall = ''
>      install -Dm444 -t $out/share/doc/zopfli ../README*
> +    cp $src/src/zopfli/*.h $dev/include/

This doesn't actually seem to make any difference?
Note: I change this from `$out` to `$dev` as headers should not be in the runtime closure.
