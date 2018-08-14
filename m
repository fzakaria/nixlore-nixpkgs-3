From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fflas-ffpack: Add darwin support
Date: Tue, 14 Aug 2018 20:42:35 +0000
Message-ID: <45013.rc210096593@nixpkgs.nixlore.dev>
In-Reply-To: <45013.patch.8374400cecdc@nixpkgs.nixlore.dev>
References: <45013@nixpkgs.nixlore.dev> <45013.patch.8374400cecdc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45013#discussion_r210096593
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/fflas-ffpack/default.nix b/pkgs/development/libraries/fflas-ffpack/default.nix
> @@ -6,20 +6,29 @@ stdenv.mkDerivation rec {
> [...]
>    ];
> +
>    nativeBuildInputs = [
>      autoreconfHook
>      pkgconfig
> -  ] ++ stdenv.lib.optionals doCheck checkInputs;
> +  ] ++ stdenv.lib.optionals doInstallCheck checkInputs;
> +

Not sure what github is telling me here. Are you adding whitespace at the start of the line / changing spaces to tabs or something?
