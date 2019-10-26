From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Sat, 26 Oct 2019 01:49:22 +0000
Message-ID: <70352.rc339281305@nixpkgs.nixlore.dev>
In-Reply-To: <70352.rc337162805@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev> <70352.rc337162805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#discussion_r339281305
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

I'm afraid you didn't get my point (there is no point in copying files which shall be delete then again => it is  xor for the two `postInstall` strings), or I didn't understand `optionalString`. Please show me how you would change the code, then we can know for sure what we are talking about.
