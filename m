From: "phanirithvij" <phanirithvij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stencila: init at 2.19.0
Date: Mon, 21 Dec 2026 19:18:55 +0000
Message-ID: <605578.rc5006588141@nixpkgs.nixlore.dev>
In-Reply-To: <605578.patch.16122a2959fb@nixpkgs.nixlore.dev>
References: <605578@nixpkgs.nixlore.dev> <605578.patch.16122a2959fb@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605578#discussion_r5006588141
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/stencila/package.nix b/pkgs/by-name/st/stencila/package.nix
> @@ -0,0 +1,140 @@
> [...]
> +    openssl
> +    sqlite
> +    zstd
> +  ];
> +
> +  preBuild = ''
> +    mkdir -p web/dist
> +    cp -r ${finalAttrs.passthru.webDist}/. web/dist/

```suggestion
    mkdir -p web
    ln -s ${finalAttrs.passthru.webDist} web/dist
```
I think this works avoiding unncessary copying of files and we also use `finalAttrs.passthru.webDist` as a dependency of stencila with this.

Eg.
```
nix-repl> y = stdenv.mkDerivation { name = "y"; dontUnpack = true; dontBuild = true; installPhase = "mkdir $out; touch $out/y"; }

nix-repl> x = stdenv.mkDerivation { name = "x"; dontUnpack = true; dontBuild = true; installPhase = "mkdir $out; ln -s ${y}/y $out/x"; }

nix-repl> z = stdenv.mkDerivation { name = "z"; dontUnpack = true; dontBuild = true; installPhase = "mkdir $out; cp -r ${y}/. $out/"; }

nix-repl> :b z

This derivation produced the following outputs:
  out -> /nix/store/i08njckm68kga9w6p0qi6v5lkfjmkx1c-z
[2 built]
nix-repl> :b x

This derivation produced the following outputs:
  out -> /nix/store/sa12z0nf05pqfwsw8czwc1dwhkincywf-x
[3 built]
nix-repl> :b y

This derivation produced the following outputs:
  out -> /nix/store/fjkf66aa5s5qf2i2ygygk8pn8v62jjq7-y
[3 built]
```
```console
$ nix-store -q --tree /nix/store/sa12z0nf05pqfwsw8czwc1dwhkincywf-x
/nix/store/sa12z0nf05pqfwsw8czwc1dwhkincywf-x
└───/nix/store/fjkf66aa5s5qf2i2ygygk8pn8v62jjq7-y
$ nix-store -q --tree /nix/store/i08njckm68kga9w6p0qi6v5lkfjmkx1c-z
/nix/store/i08njckm68kga9w6p0qi6v5lkfjmkx1c-z
```
