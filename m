From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] Flatpak
Date: Tue, 15 May 2018 12:01:22 +0000
Message-ID: <33371.rc188260119@nixpkgs.nixlore.dev>
In-Reply-To: <33371.patch.1c0436371405@nixpkgs.nixlore.dev>
References: <33371@nixpkgs.nixlore.dev> <33371.patch.1c0436371405@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33371#discussion_r188260119
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/flatpak.nix b/nixos/tests/flatpak.nix
> @@ -0,0 +1,23 @@
> [...]
> +  };
> +
> +  machine = { config, pkgs, ... }: {
> +    imports = [ ./common/x11.nix ];
> +    services.xserver.desktopManager.gnome3.enable = true; # TODO: figure out minimal environment where the tests work
> +    services.flatpak.enable = true;
> +    environment.systemPackages = with pkgs; [ gnupg gnome-desktop-testing ostree python2 ];
> +    virtualisation.memorySize = 2048;

If you want the test to run on i686, this should be 2047 due to a memory limitation in `qemu-system-i386`
