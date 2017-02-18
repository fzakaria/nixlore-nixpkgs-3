From: "fpletz" <fpletz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg21: Fix scdaemon for usb smartcards
Date: Sat, 18 Feb 2017 12:28:15 +0000
Message-ID: <22891.rc101892131@nixpkgs.nixlore.dev>
In-Reply-To: <22891.patch.f0b78c74e289@nixpkgs.nixlore.dev>
References: <22891@nixpkgs.nixlore.dev> <22891.patch.f0b78c74e289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22891#discussion_r101892131
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/21.nix b/pkgs/tools/security/gnupg/21.nix
> @@ -29,7 +29,12 @@ stdenv.mkDerivation rec {
> [...]
>    NIX_LDFLAGS = stdenv.lib.optionalString stdenv.isDarwin "-lintl";
>  
> -  patches = [ ./fix-libusb-include-path.patch ];
> +  patches = [
> +    ./fix-libusb-include-path.patch
> +    # TODO: Remove the following patches on the next gnupg release after 2.1.18
> +    ./0028-scd-Backport-two-fixes-from-master.patch
> +    ./0029-scd-Fix-use-case-of-PC-SC.patch

Can we maybe fetch these patches from gnupg's version control system instead of adding them to nixpkgs?
