From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pharo: Simple fix for Iceberg
Date: Tue, 18 Dec 2018 09:28:48 +0000
Message-ID: <52466.rc242461020@nixpkgs.nixlore.dev>
In-Reply-To: <52466.rc242460782@nixpkgs.nixlore.dev>
References: <52466@nixpkgs.nixlore.dev> <52466.rc242460782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52466#discussion_r242461020
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/pharo/vm/build-vm.nix b/pkgs/development/pharo/vm/build-vm.nix
> @@ -92,6 +92,9 @@ stdenv.mkDerivation rec {
>      LD_LIBRARY_PATH="\$LD_LIBRARY_PATH:$libs" exec $out/pharo "\$@"
>      EOF
>      chmod +x "$out/bin/${cmd}"
> +    cp ${libgit2}/lib/libgit2.so.0.26.6 "$out/"
> +    cp ${libgit2}/lib/libgit2.so.26 "$out/"
> +    cp ${libgit2}/lib/libgit2.so "$out/"

` ln -s ${libgit2}/lib/libgit2.so* "$out"`
