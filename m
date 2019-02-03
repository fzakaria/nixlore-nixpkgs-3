From: "dtzWill" <dtzWill@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boehm-gc: fix cross build of dependent packages
Date: Sun, 03 Feb 2019 20:25:00 +0000
Message-ID: <54402.rc253317805@nixpkgs.nixlore.dev>
In-Reply-To: <54402.patch.30cda188e566@nixpkgs.nixlore.dev>
References: <54402@nixpkgs.nixlore.dev> <54402.patch.30cda188e566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/54402#discussion_r253317805
X-GitHub-Login: dtzWill
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/boehm-gc/default.nix b/pkgs/development/libraries/boehm-gc/default.nix
> @@ -35,7 +35,12 @@ stdenv.mkDerivation rec {
>    configureFlags =
>      [ "--enable-cplusplus" ]
>      ++ lib.optional enableLargeConfig "--enable-large-config"
> -    ++ lib.optional (stdenv.hostPlatform.libc == "musl") "--disable-static";
> +    ++ lib.optional (stdenv.hostPlatform.libc == "musl") "--disable-static"

I wish I could remember why this is here, I'm not sure it's needed anymore but it's not hurting anyone as-is... xD
