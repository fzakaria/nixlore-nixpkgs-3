From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnupg: take libusb include path from pkg-config
Date: Fri, 21 Oct 2016 08:36:37 +0000
Message-ID: <19734.rc84439416@nixpkgs.nixlore.dev>
In-Reply-To: <19734.patch.2383ad58994b@nixpkgs.nixlore.dev>
References: <19734@nixpkgs.nixlore.dev> <19734.patch.2383ad58994b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19734#discussion_r84439416
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/security/gnupg/fix-libusb-include-path.patch b/pkgs/tools/security/gnupg/fix-libusb-include-path.patch
> @@ -0,0 +1,11 @@
> +--- a/configure
> ++++ b/configure
> +@@ -8872,7 +8872,7 @@
> +    { $as_echo "$as_me:${as_lineno-$LINENO}: checking libusb include dir" >&5
> + $as_echo_n "checking libusb include dir... " >&6; }
> +    usb_incdir_found="no"
> +-   for _incdir in "" "/usr/include/libusb-1.0" "/usr/local/include/libusb-1.0"; do
> ++   for _incdir in "" "/usr/include/libusb-1.0" "/usr/local/include/libusb-1.0" "$($PKG_CONFIG --variable=includedir libusb-1.0)/libusb-1.0"; do

Why didn't you remove those impure paths from the list? Nix builds should never use those locations.
