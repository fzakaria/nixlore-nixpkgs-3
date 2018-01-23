From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flex: fix for cross
Date: Tue, 23 Jan 2018 00:32:53 +0000
Message-ID: <34170.rc163113476@nixpkgs.nixlore.dev>
In-Reply-To: <34170.patch.cafe25224fd5@nixpkgs.nixlore.dev>
References: <34170@nixpkgs.nixlore.dev> <34170.patch.cafe25224fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34170#discussion_r163113476
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
> @@ -19,27 +19,30 @@ stdenv.mkDerivation rec {
> [...]
>    })];
> -  nativeBuildInputs = [ autoreconfHook help2man ];
>  
> +  nativeBuildInputs = [ buildPackages.stdenv.cc autoreconfHook help2man ];
>    buildInputs = [ bison ];
> -
> -  propagatedBuildInputs = [ m4 ];
> +  nativePropagatedBuildInputs = [ m4 ];

`nativePropagatedBuildInputs` isn't a thing (it would be `propagatedNativeBuildInputs`) but I don't think this needs to be changed at all.
