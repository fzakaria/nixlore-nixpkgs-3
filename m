From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Cross-compiled NixOS
Date: Mon, 05 Mar 2018 16:01:02 +0000
Message-ID: <36187.rc172235678@nixpkgs.nixlore.dev>
In-Reply-To: <36187.rc172028202@nixpkgs.nixlore.dev>
References: <36187@nixpkgs.nixlore.dev> <36187.rc172028202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/36187#discussion_r172235678
X-GitHub-Login: Ericson2314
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

Yeah that's all correct.
