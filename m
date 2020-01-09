From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ocamlPackages.ppxfind: dontStrip for all versions
Date: Thu, 09 Jan 2020 03:26:34 +0000
Message-ID: <77353.rc364545071@nixpkgs.nixlore.dev>
In-Reply-To: <77353.patch.b8c0e8b6b7ce@nixpkgs.nixlore.dev>
References: <77353@nixpkgs.nixlore.dev> <77353.patch.b8c0e8b6b7ce@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/77353#discussion_r364545071
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/ocaml-modules/ppxfind/default.nix b/pkgs/development/ocaml-modules/ppxfind/default.nix
> @@ -12,14 +12,12 @@ buildDunePackage (rec {
>  
>  	buildInputs = [ ocaml-migrate-parsetree ];
>  
> +  dontStrip = true;

```suggestion
  # Don't run the native `strip' when cross-compiling.
  dontStrip = stdenv.hostPlatform != stdenv.buildPlatform;
```
