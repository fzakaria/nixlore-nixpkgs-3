From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: hardcode HEXDATE
Date: Wed, 18 Mar 2020 23:58:07 +0000
Message-ID: <82839.rc394705910@nixpkgs.nixlore.dev>
In-Reply-To: <82839.patch.c9c0277e0a63@nixpkgs.nixlore.dev>
References: <82839@nixpkgs.nixlore.dev> <82839.patch.c9c0277e0a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82839#discussion_r394705910
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -66,6 +66,7 @@ stdenv.mkDerivation {
>      "DATADIR=$(out)/share"
>      "MANDIR=$(out)/share/man"
>      "PERL=perl"
> +    "HEXDATE=0x5e71e89e" # hardcode HEXDATE to improve reproducibility

What's the meaning behind 0x5e71e89e?
