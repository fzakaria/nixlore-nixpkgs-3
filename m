From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ocamlPackages: add crowbar, enable crowbar tests
Date: Fri, 22 May 2020 12:01:51 +0000
Message-ID: <88475.rc429206142@nixpkgs.nixlore.dev>
In-Reply-To: <88475.rc428870767@nixpkgs.nixlore.dev>
References: <88475@nixpkgs.nixlore.dev> <88475.rc428870767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88475#discussion_r429206142
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/afl-persistent/default.nix b/pkgs/development/ocaml-modules/afl-persistent/default.nix
> @@ -0,0 +1,39 @@
> [...]
> +    sed -i 's/ && \.\/test$//' build.sh
> +    sed -i '/^ocamlopt.*test.ml -o test$/ s/$/2/' build.sh
> +    patchShebangs build.sh
> +  '';
> +
> +  buildPhase = "./build.sh";
> +  installPhase = ''
> +    ${opam}/bin/opam-installer --prefix=$out --libdir=lib/ocaml/${ocaml.version}/site-lib/ ${pname}.install

thanks good suggestion!
