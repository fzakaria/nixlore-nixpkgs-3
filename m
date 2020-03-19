From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: hardcode HEXDATE
Date: Thu, 19 Mar 2020 18:06:07 +0000
Message-ID: <82839.rc395222179@nixpkgs.nixlore.dev>
In-Reply-To: <82839.patch.c9c0277e0a63@nixpkgs.nixlore.dev>
References: <82839@nixpkgs.nixlore.dev> <82839.patch.c9c0277e0a63@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82839#discussion_r395222179
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -66,6 +66,7 @@ stdenv.mkDerivation {
>      "DATADIR=$(out)/share"
>      "MANDIR=$(out)/share/man"
>      "PERL=perl"
> +    "HEXDATE=0x00000000" # hardcode HEXDATE to improve reproducibility

(From the previous change)

> It's was current time as of making this pull request, I could put something else, although worth noting the value is used for integrity checking, so 0x00000000 is non-ideal, but maybe I should use such a value.

I'm out of the loop, but how is it affecting integrity checking, and what makes 0x0 not ideal? Would another extremely arbitrary but non-zero value be better? e.g. 0x12345678, 0xABCDABCD or 0x11111111.
