From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluez: add configuration options to package
Date: Mon, 04 May 2020 13:15:04 +0000
Message-ID: <86677.rc419426036@nixpkgs.nixlore.dev>
In-Reply-To: <86677.patch.f4db212318d0@nixpkgs.nixlore.dev>
References: <86677@nixpkgs.nixlore.dev> <86677.patch.f4db212318d0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86677#discussion_r419426036
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/bluez/default.nix b/pkgs/os-specific/linux/bluez/default.nix
> @@ -11,114 +11,189 @@
> [...]
> -    homepage = http://www.bluez.org/;
> -    license = with licenses; [ gpl2 lgpl21 ];
> -    platforms = platforms.linux;
> -    repositories.git = https://git.kernel.org/pub/scm/bluetooth/bluez.git;
> -  };
> -}
> +let
> +  configEnableFlag = flag : ( enabled : if enabled then "--enable-" + flag else "" );

See https://nixos.org/nixpkgs/manual/#function-library-lib.strings.enableFeature .
