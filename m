From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] networkmanager: port to Meson
Date: Mon, 22 Apr 2019 09:53:26 +0000
Message-ID: <59916.rc277252728@nixpkgs.nixlore.dev>
In-Reply-To: <59916.rc277201058@nixpkgs.nixlore.dev>
References: <59916@nixpkgs.nixlore.dev> <59916.rc277201058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59916#discussion_r277252728
X-GitHub-Login: jtojnar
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

It is hard to determine since programs may use the typelib at runtime, but since GNOME depended on it until 3.26 (IIRC), I would think all the GNOME forks like MATE will still require it.
