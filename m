From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] flex: fix for cross
Date: Tue, 23 Jan 2018 00:33:24 +0000
Message-ID: <34170.rc163113550@nixpkgs.nixlore.dev>
In-Reply-To: <34170.patch.cafe25224fd5@nixpkgs.nixlore.dev>
References: <34170@nixpkgs.nixlore.dev> <34170.patch.cafe25224fd5@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34170#discussion_r163113550
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/tools/parsing/flex/default.nix b/pkgs/development/tools/parsing/flex/default.nix
> @@ -19,27 +19,30 @@ stdenv.mkDerivation rec {
>          + "/tools/flex/patches/200-build-AC_USE_SYSTEM_EXTENSIONS-in-configure.ac.patch";
>      sha256 = "1aarhcmz7mfrgh15pkj6f7ikxa2m0mllw1i1vscsf1kw5d05lw6f";
>    })];
> -  nativeBuildInputs = [ autoreconfHook help2man ];
>  
> +  nativeBuildInputs = [ buildPackages.stdenv.cc autoreconfHook help2man ];

`buildPackages.stdenv.cc` should be a `depsBuildBuild`.
