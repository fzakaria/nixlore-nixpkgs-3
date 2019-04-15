From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnome3.gnome-keyring: CAP_IPC_LOCK gnome-keyring-daemon
Date: Mon, 15 Apr 2019 19:52:07 +0000
Message-ID: <59630.rc275519032@nixpkgs.nixlore.dev>
In-Reply-To: <59630.rc275516891@nixpkgs.nixlore.dev>
References: <59630@nixpkgs.nixlore.dev> <59630.rc275516891@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59630#discussion_r275519032
X-GitHub-Login: jtojnar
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

This is a daemon, any usage other than through NixOS module is not supported.
