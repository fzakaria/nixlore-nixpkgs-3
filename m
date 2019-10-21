From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] systemd: add systemd-importd
Date: Mon, 21 Oct 2019 07:56:16 +0000
Message-ID: <70352.rc336879092@nixpkgs.nixlore.dev>
In-Reply-To: <70352.rc336808133@nixpkgs.nixlore.dev>
References: <70352@nixpkgs.nixlore.dev> <70352.rc336808133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70352#discussion_r336879092
X-GitHub-Login: wucke13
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

But that way the build itself becomes fat again, since one at least has to fetch all that stuff for building a normal `gnupg`?
