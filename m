From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnumake3: remove
Date: Sun, 03 Jun 2018 21:19:20 +0000
Message-ID: <37658.rc192602728@nixpkgs.nixlore.dev>
In-Reply-To: <37658.rc192558412@nixpkgs.nixlore.dev>
References: <37658@nixpkgs.nixlore.dev> <37658.rc192558412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37658#discussion_r192602728
X-GitHub-Login: jtojnar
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

I measured it and both ninja and make back-ends seem to average slightly above five seconds on my machine. For larger codebases, though, ninja is significantly faster even when building from scratch according to my experiments. http://voices.canonical.com/jussi.pakkanen/2012/02/28/speed-bumps-hide-in-places-where-you-least-expect-them/ agrees with my observations.
