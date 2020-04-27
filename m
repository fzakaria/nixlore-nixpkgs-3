From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] make libusb1 dependencies explicit
Date: Mon, 27 Apr 2020 10:18:49 +0000
Message-ID: <85965.rc415689915@nixpkgs.nixlore.dev>
In-Reply-To: <85965.rc414902403@nixpkgs.nixlore.dev>
References: <85965@nixpkgs.nixlore.dev> <85965.rc414902403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85965#discussion_r415689915
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/usbredir/default.nix b/pkgs/development/libraries/usbredir/default.nix
> @@ -12,14 +12,13 @@ stdenv.mkDerivation rec {
>    NIX_CFLAGS_COMPILE = "-Wno-error";
>  
>    nativeBuildInputs = [ pkgconfig ];
> -  buildInputs = [ libusb ];
> -  propagatedBuildInputs = [ libusb ];

I added `libusb1` back to `usbredir`'s `propagatedBuildInputs`.
