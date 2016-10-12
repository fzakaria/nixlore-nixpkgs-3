From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Wed, 12 Oct 2016 07:57:27 +0000
Message-ID: <16286.rc82953144@nixpkgs.nixlore.dev>
In-Reply-To: <16286.patch.213dc2144357@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev> <16286.patch.213dc2144357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#discussion_r82953144
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/21.nix b/pkgs/tools/security/gnupg/21.nix
> @@ -31,7 +31,8 @@ stdenv.mkDerivation rec {
>      sed -i 's,"libpcsclite\.so[^"]*","${pcsclite}/lib/libpcsclite.so",g' scd/scdaemon.c
>    ''; #" fix Emacs syntax highlighting :-(
>  
> -  configureFlags = optional guiSupport "--with-pinentry-pgm=${pinentry}/bin/pinentry";
> +  gpgPinentryBinaryPath = pinentry.gpgPinentryBinaryPath or "bin/pinentry";

This is kinda ugly :(
I would just make `pinentry.binaryPath` passthru in both `pinentry` and `pinentry-mac`.
