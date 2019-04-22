From: "hedning" <hedning@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-keyring: CAP_IPC_LOCK gnome-keyring-daemon
Date: Mon, 22 Apr 2019 13:14:36 +0000
Message-ID: <59630.rc277286717@nixpkgs.nixlore.dev>
In-Reply-To: <59630.rc275516891@nixpkgs.nixlore.dev>
References: <59630@nixpkgs.nixlore.dev> <59630.rc275516891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59630#discussion_r277286717
X-GitHub-Login: hedning
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/gnome-3/core/gnome-keyring/default.nix b/pkgs/desktops/gnome-3/core/gnome-keyring/default.nix
> @@ -46,6 +46,16 @@ stdenv.mkDerivation rec {
> [...]
>  
> +  # Use wrapped gnome-keyring-daemon with cap_ipc_lock=ep
> +  postFixup = ''
> +    files=($out/etc/xdg/autostart/* $out/share/dbus-1/services/*)
> +
> +    for file in ''${files[*]}; do
> +      substituteInPlace $file \
> +        --replace "$out/bin/gnome-keyring-daemon" "/run/wrappers/bin/gnome-keyring-daemon"

Yep, something similar is even done for the dbus-daemon apparently:
https://github.com/NixOS/nixpkgs/blob/73debdc298aeb28fe1a86a0b230b34cb11ea5d93/pkgs/development/libraries/dbus/default.nix#L33
