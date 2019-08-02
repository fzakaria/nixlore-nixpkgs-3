From: "vbgl" <vbgl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.secp256k1: init at 0.4.0
Date: Fri, 02 Aug 2019 12:45:47 +0000
Message-ID: <65627.rc310114011@nixpkgs.nixlore.dev>
In-Reply-To: <65627.patch.cbf2525427ee@nixpkgs.nixlore.dev>
References: <65627@nixpkgs.nixlore.dev> <65627.patch.cbf2525427ee@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65627#discussion_r310114011
X-GitHub-Login: vbgl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/ocaml-packages.nix b/pkgs/top-level/ocaml-packages.nix
> @@ -591,6 +591,8 @@ let
>  
>      result = callPackage ../development/ocaml-modules/ocaml-result { };
>  
> +    secp256k1 = callPackage ../development/ocaml-modules/secp256k1 { };

This package should not receive itself as argument but the C library; here is a possible fix.

```suggestion
    secp256k1 = callPackage ../development/ocaml-modules/secp256k1 {
      inherit (pkgs) secp256k1;
    };
```
