From: "cpages" <cpages@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kodi: add Wayland support
Date: Wed, 10 Apr 2019 21:45:13 +0000
Message-ID: <58400.rc274177201@nixpkgs.nixlore.dev>
In-Reply-To: <58400.patch.e1f802dfef27@nixpkgs.nixlore.dev>
References: <58400@nixpkgs.nixlore.dev> <58400.patch.e1f802dfef27@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/58400#discussion_r274177201
X-GitHub-Login: cpages
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/video/kodi/default.nix b/pkgs/applications/video/kodi/default.nix
> @@ -144,7 +146,10 @@ in stdenv.mkDerivation rec {
>      ++ lib.optional  sambaSupport    samba
>      ++ lib.optional  udevSupport     udev
>      ++ lib.optional  usbSupport      libusb
> -    ++ lib.optional  vdpauSupport    libvdpau;
> +    ++ lib.optional  vdpauSupport    libvdpau
> +    ++ lib.optional  useWayland [
> +      wayland waylandpp libxkbcommon.dev

Please add a comment if we cannot sort out needing .dev
