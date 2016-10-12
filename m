From: "oxij" <oxij@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Enhance gnupg experience on OS X
Date: Wed, 12 Oct 2016 07:55:44 +0000
Message-ID: <16286.rc82952897@nixpkgs.nixlore.dev>
In-Reply-To: <16286.patch.213dc2144357@nixpkgs.nixlore.dev>
References: <16286@nixpkgs.nixlore.dev> <16286.patch.213dc2144357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/16286#discussion_r82952897
X-GitHub-Login: oxij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/pinentry-mac/default.nix b/pkgs/tools/security/pinentry-mac/default.nix
> @@ -17,6 +17,8 @@ stdenv.mkDerivation rec {
>      mv build/Release/pinentry-mac.app $out/Applications
>    '';
>  
> +  gpgPinentryBinaryPath = "Applications/pinentry-mac.app/Contents/MacOS/pinentry-mac";

AFAIK, this needs to be a `passthru`
