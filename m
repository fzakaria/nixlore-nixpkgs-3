From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iasl: integrate upstream patch for acpica/acpica#387
Date: Tue, 05 Jun 2018 15:46:28 +0000
Message-ID: <41481.rc193124187@nixpkgs.nixlore.dev>
In-Reply-To: <41481.patch.4dd015539a0c@nixpkgs.nixlore.dev>
References: <41481@nixpkgs.nixlore.dev> <41481.patch.4dd015539a0c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/41481#discussion_r193124187
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/iasl/default.nix b/pkgs/development/compilers/iasl/default.nix
> @@ -11,14 +11,19 @@ stdenv.mkDerivation rec {
> [...]
> -    "-Wno-error=format-overflow"
>    ];
>  
>    buildFlags = "iasl";
>  
>    buildInputs = [ bison flex ];
>  
> +  patches = fetchurl {

Please use `fetchpatch` instead.
