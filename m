From: "sugar700" <sugar700@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] syslinux: hardcode HEXDATE
Date: Thu, 19 Mar 2020 07:48:10 +0000
Message-ID: <82839.rc394840827@nixpkgs.nixlore.dev>
In-Reply-To: <82839.rc394705910@nixpkgs.nixlore.dev>
References: <82839@nixpkgs.nixlore.dev> <82839.rc394705910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82839#discussion_r394840827
X-GitHub-Login: sugar700
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/syslinux/default.nix b/pkgs/os-specific/linux/syslinux/default.nix
> @@ -66,6 +66,7 @@ stdenv.mkDerivation {
>      "DATADIR=$(out)/share"
>      "MANDIR=$(out)/share/man"
>      "PERL=perl"
> +    "HEXDATE=0x5e71e89e" # hardcode HEXDATE to improve reproducibility

It's was current time as of making this pull request, I could put something else, although worth noting the value is used for integrity checking, so 0x00000000 is non-ideal, but maybe I should use such a value.
