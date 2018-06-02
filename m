From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gnumake3: remove
Date: Sat, 02 Jun 2018 12:23:37 +0000
Message-ID: <37658.rc192558412@nixpkgs.nixlore.dev>
In-Reply-To: <37658.patch.0244d8b094e0@nixpkgs.nixlore.dev>
References: <37658@nixpkgs.nixlore.dev> <37658.patch.0244d8b094e0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37658#discussion_r192558412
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

Could you add ninja, it is usually faster than make.
