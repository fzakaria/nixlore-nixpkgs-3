From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: port to Meson
Date: Mon, 22 Apr 2019 03:58:30 +0000
Message-ID: <59916.rc277201058@nixpkgs.nixlore.dev>
In-Reply-To: <59916.patch.a961a289a9b2@nixpkgs.nixlore.dev>
References: <59916@nixpkgs.nixlore.dev> <59916.patch.a961a289a9b2@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59916#discussion_r277201058
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/network-manager/default.nix b/pkgs/tools/networking/network-manager/default.nix
> @@ -16,44 +18,34 @@ in stdenv.mkDerivation rec {
> [...]
> +    "--sysconfdir=/etc"
> +    "--localstatedir=/var"
> +    "-Dcrypto=gnutls"
> +    "-Dsession_tracking=systemd"
> +    "-Dmodem_manager=true"
> +    "-Dnmtui=true"
> +    "-Ddocs=true"
> +    "-Dlibnm_glib=true" # legacy library, TODO: remove

What in nixpkgs still needs this?
