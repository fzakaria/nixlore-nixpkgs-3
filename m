From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Wed, 23 Oct 2019 14:19:31 +0000
Message-ID: <70352.rc338077547@nixpkgs.nixlore.dev>
In-Reply-To: <70352.rc337162805@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev> <70352.rc337162805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#discussion_r338077547
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/22.nix b/pkgs/tools/security/gnupg/22.nix
> @@ -50,7 +50,14 @@ stdenv.mkDerivation rec {
>      "--with-npth-prefix=${npth}"
>    ] ++ optional guiSupport "--with-pinentry-pgm=${pinentry}/${pinentryBinaryPath}";
>  
> -  postInstall = ''
> +  postInstall = if enableMinimal

example for `optionalString` usage: https://github.com/NixOS/nixpkgs/blob/master/pkgs/tools/system/netdata/default.nix#L43
