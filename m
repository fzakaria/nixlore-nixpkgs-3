From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Mon, 21 Oct 2019 00:27:16 +0000
Message-ID: <70352.rc336808133@nixpkgs.nixlore.dev>
In-Reply-To: <70352.r304290646@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev> <70352.r304290646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#discussion_r336808133
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/minimal.nix b/pkgs/tools/security/gnupg/minimal.nix
> @@ -0,0 +1,38 @@
> [...]
> +    libusb = null;
> +    openldap = null;
> +    readline = null;
> +    zlib = null;
> +    bzip2 = null;
> +  };
> +in
> +  stdenv.mkDerivation rec {

can't you use `overrideAttrs` together with `override` here?

Or merge the whole `postInstall` cleanup into the main gnupg derivation, behind a `enableMinimal` flag defaulting to false?
