From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnumake3: remove
Date: Sun, 03 Jun 2018 21:34:56 +0000
Message-ID: <37658.rc192603180@nixpkgs.nixlore.dev>
In-Reply-To: <37658.rc192558412@nixpkgs.nixlore.dev>
References: <37658@nixpkgs.nixlore.dev> <37658.rc192558412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37658#discussion_r192603180
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/lensfun/default.nix b/pkgs/development/libraries/lensfun/default.nix
> @@ -9,8 +9,8 @@ stdenv.mkDerivation rec {
>      sha256 = "0cfk8jjhs9nbfjfdy98plrj9ayi59aph0nx6ppslgjhlcvacm2xf";
>    };
>  
> -  nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ glib zlib libpng cmake gnumake3 ];
> +  nativeBuildInputs = [ cmake pkgconfig ];

I don't think that individual packages built with CMake should switch to Ninja without a good reason; however I'd mildly approve switching all CMake projects in Nixpkgs to Ninja by default. The upsides of Ninja are possibly faster build, more concise output, better debugability (especially with issues of parallel building) due to the ability to query the build graph, but an irksome downside is that console output (compiler warnings and errors) is not colorized.
