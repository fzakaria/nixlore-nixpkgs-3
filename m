From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Couple of media conteiner descriptions
Date: Fri, 28 Dec 2018 15:09:52 +0000
Message-ID: <53012.rc244341115@nixpkgs.nixlore.dev>
In-Reply-To: <53012.patch.b86a583592b0@nixpkgs.nixlore.dev>
References: <53012@nixpkgs.nixlore.dev> <53012.patch.b86a583592b0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53012#discussion_r244341115
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/mp4v2/default.nix b/pkgs/development/libraries/mp4v2/default.nix
> @@ -25,8 +25,14 @@ stdenv.mkDerivation rec {
> [...]
> +    longDescription = ''
> +      MP4v2 library provides an API to work with mp4 files
> +      as defined by ISO-IEC:14496-1:2001 MPEG-4 Systems.
> +      This container format is derived from Apple's QuickTime format.
> +    '';
>      homepage = https://code.google.com/archive/p/mp4v2/;
> -    maintainers = [ ];
> +    maintainers = [ Anton-Latukha ];

Need to refer to `lib.maintainers` or somesuch here, otherwise this is an eval error.
