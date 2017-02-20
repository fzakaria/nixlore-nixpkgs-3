From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] add setup-hook to fix darwin frameworks
Date: Mon, 20 Feb 2017 14:54:33 +0000
Message-ID: <22571.rc102034230@nixpkgs.nixlore.dev>
In-Reply-To: <22571.rc100168545@nixpkgs.nixlore.dev>
References: <22571@nixpkgs.nixlore.dev> <22571.rc100168545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22571#discussion_r102034230
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libusb1/default.nix b/pkgs/development/libraries/libusb1/default.nix
> @@ -11,9 +11,8 @@ stdenv.mkDerivation rec {
>    outputs = [ "out" "dev" ]; # get rid of propagating systemd closure
>  
>    buildInputs = [ pkgconfig ];
> -  propagatedBuildInputs =
> -    stdenv.lib.optional stdenv.isLinux systemd ++
> -    stdenv.lib.optionals stdenv.isDarwin [ libobjc IOKit ];
> +  propagatedBuildInputs = stdenv.lib.optional stdenv.isLinux systemd
> +    ++ stdenv.lib.optionals stdenv.isDarwin [ fixDarwinFrameworks libobjc IOKit ];

Yeah, I guess
