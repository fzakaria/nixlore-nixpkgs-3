From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxcrypt: init at 4.4.16
Date: Sat, 23 May 2020 10:37:18 +0000
Message-ID: <86851.rc429534872@nixpkgs.nixlore.dev>
In-Reply-To: <86851.patch.9195b94d628f@nixpkgs.nixlore.dev>
References: <86851@nixpkgs.nixlore.dev> <86851.patch.9195b94d628f@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86851#discussion_r429534872
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libxcrypt/default.nix b/pkgs/development/libraries/libxcrypt/default.nix
> @@ -0,0 +1,32 @@
> [...]
> +  preConfigure = ''
> +    patchShebangs autogen.sh
> +    ./autogen.sh
> +  '';
> +
> +  configureFlags = stdenv.lib.optional stdenv.hostPlatform.isx86 "--enable-fat=yes";
> +
> +  nativeBuildInputs = [ autoconf automake libtool pkg-config ];

Use `autoreconfHook` and remove that `preConfigure`.
