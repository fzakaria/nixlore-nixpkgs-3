From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Cross-compiled NixOS
Date: Sat, 03 Mar 2018 20:48:33 +0000
Message-ID: <36187.rc172028202@nixpkgs.nixlore.dev>
In-Reply-To: <36187.patch.20072d733bd6@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev> <36187.patch.20072d733bd6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187#discussion_r172028202
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/default.nix b/nixos/doc/manual/default.nix
> @@ -139,7 +139,7 @@ let
>  
>    manual-combined = runCommand "nixos-manual-combined"
>      { inherit sources;
> -      buildInputs = [ libxml2 libxslt ];
> +      nativeBuildInputs = [ buildPackages.libxml2 buildPackages.libxslt ];

Why does this need both `nativeBuildInputs` and `buildPackages`? Isn`t
````
      nativeBuildInputs = [ libxml2 libxslt ];
````

enough?
