From: "jwiegley" <jwiegley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnumake3: remove
Date: Sun, 03 Jun 2018 18:19:32 +0000
Message-ID: <37658.rc192598189@nixpkgs.nixlore.dev>
In-Reply-To: <37658.rc192558412@nixpkgs.nixlore.dev>
References: <37658@nixpkgs.nixlore.dev> <37658.rc192558412@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37658#discussion_r192598189
X-GitHub-Login: jwiegley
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

I'd think that in the context of Nix, make vs. ninja wouldn't make much difference. Ninja is certainly faster at determining that *nothing needs to be done*, but when you are building the project for the first time, and Ninja hasn't built up its databases yet, then I'd be surprised if the build time were changed significantly.
