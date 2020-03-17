From: "kolbycrouch" <kolbycrouch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] retroarch: 1.8.1 -> 1.8.5
Date: Tue, 17 Mar 2020 00:01:53 +0000
Message-ID: <82633.rc393375677@nixpkgs.nixlore.dev>
In-Reply-To: <82633.rc393363054@nixpkgs.nixlore.dev>
References: <82633@nixpkgs.nixlore.dev> <82633.rc393363054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82633#discussion_r393375677
X-GitHub-Login: kolbycrouch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/misc/emulators/retroarch/default.nix b/pkgs/misc/emulators/retroarch/default.nix
> @@ -50,7 +50,7 @@ in stdenv.mkDerivation rec {
>  
>    enableParallelBuilding = true;
>  
> -  configureFlags = if stdenv.isLinux then [ "--enable-kms" ] else "";
> +  configureFlags = stdenv.lib.optionals stdenv.isLinux [ "--enable-kms" "--enable-egl" ];

I thought that it didn't pick it up when I tested it on aarch64. Maybe it does though. I'm still afraid to change anything until I understand why the check is failing, if it matters.
