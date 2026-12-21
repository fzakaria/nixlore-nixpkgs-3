From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] ocamlPackages.dolmen: 0.10 -> 0.11, alt-ergo: 2.6.5 -> 2.7.0pre3, colibri2: 0.6 -> 0.7.1, why3find: 1.3.1 -> 1.4.0
Date: Mon, 21 Dec 2026 16:39:50 +0000
Message-ID: <603639.rc5004621214@nixpkgs.nixlore.dev>
In-Reply-To: <603639.patch.c2006c167eab@nixpkgs.nixlore.dev>
References: <603639@nixpkgs.nixlore.dev> <603639.patch.c2006c167eab@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603639#discussion_r5004621214
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/al/alt-ergo/package.nix b/pkgs/by-name/al/alt-ergo/package.nix
> @@ -1,64 +1,70 @@
> [...]
>    alt-ergo-lib = ocamlPackages.buildDunePackage {
>      pname = "alt-ergo-lib";
> -    inherit version src;
> +    inherit version src postPatch;
>      buildInputs = with ocamlPackages; [ ppx_blob ];
> +    nativeBuildInputs = with ocamlPackages; [
> +      crunch
> +    ];

You may want to use `ocaml-crunch.out` instead of `ocamlPackages.crunch`.
