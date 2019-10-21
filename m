From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Mon, 21 Oct 2019 20:26:12 +0000
Message-ID: <70352.rc337222218@nixpkgs.nixlore.dev>
In-Reply-To: <70352.rc337162805@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev> <70352.rc337162805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#discussion_r337222218
X-GitHub-Login: wucke13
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

Can you give me an example for that? I thought that it would append string b to string a if condition is true. I don't want that, as there is no point in copying files which shall be delete then again.

Regarding the `gpg2` binary: I don't think that's necessary
https://github.com/systemd/systemd/blob/2d901d33a90ef9d3fe01ac66c4894c9e6bf48ce0/src/import/pull-common.c#L493 calls `gpg2` first, then `gpg`. Because of that, having `gpg` only is fine, though having `gpg2` only probably fails.
