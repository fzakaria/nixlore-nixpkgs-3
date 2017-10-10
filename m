From: "LnL7" <LnL7@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Qt4: Fix Darwin build
Date: Tue, 10 Oct 2017 19:26:14 +0000
Message-ID: <30238.rc143828140@nixpkgs.nixlore.dev>
In-Reply-To: <30238.rc143827459@nixpkgs.nixlore.dev>
References: <30238@nixpkgs.nixlore.dev> <30238.rc143827459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/30238#discussion_r143828140
X-GitHub-Login: LnL7
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/qt-4.x/4.8/default.nix b/pkgs/development/libraries/qt-4.x/4.8/default.nix
> @@ -164,7 +164,7 @@ stdenv.mkDerivation rec {
>  
>    nativeBuildInputs = [ perl pkgconfig which ];
>  
> -  enableParallelBuilding = false;
> +  enableParallelBuilding = stdenv.isDarwin;

https://github.com/NixOS/nixpkgs/commit/da9115128cd5a200a82fc1d30c6ae1849fae2fb6, might be safer to keep it disabled.
