From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] softether module: fix dataDir option
Date: Fri, 23 Feb 2018 12:27:30 +0000
Message-ID: <35343.rc170239328@nixpkgs.nixlore.dev>
In-Reply-To: <35343.patch.c6cd69341afe@nixpkgs.nixlore.dev>
References: <35343@nixpkgs.nixlore.dev> <35343.patch.c6cd69341afe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35343#discussion_r170239328
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/softether/4.18.nix b/pkgs/servers/softether/4.18.nix
> @@ -48,6 +48,6 @@ stdenv.mkDerivation rec {
>      homepage = https://www.softether.org/;
>      license = licenses.gpl2;
>      maintainers = [ maintainers.rick68 ];
> -    platforms = platforms.linux;
> +    platforms = filter (p: p != "aarch64-linux") platforms.linux;

The compiler options restricts softether to exactly `x86_64-linux`. So just put `platforms = ['x86_64-linux'];` here.
