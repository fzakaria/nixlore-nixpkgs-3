From: "rydnr" <rydnr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pharo: Simple fix for Iceberg
Date: Wed, 19 Dec 2018 09:13:53 +0000
Message-ID: <52466.rc242839477@nixpkgs.nixlore.dev>
In-Reply-To: <52466.rc242460782@nixpkgs.nixlore.dev>
References: <52466@nixpkgs.nixlore.dev> <52466.rc242460782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/52466#discussion_r242839477
X-GitHub-Login: rydnr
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

>  This is needed because Iceberg assumes it'll be using the libgit2 bundled by Pharo, which is expected to be in the same folder as the VM itself. Even if libgit2 dependency is resolved at runtime, Iceberg performs that check and would fail if the file is not where Iceberg expects it to be.
