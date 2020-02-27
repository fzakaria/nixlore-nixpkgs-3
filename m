From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tlp: 1.2.2 -> 1.3.1
Date: Thu, 27 Feb 2020 13:48:35 +0000
Message-ID: <81087.rc385135925@nixpkgs.nixlore.dev>
In-Reply-To: <81087.patch.ee7becd91863@nixpkgs.nixlore.dev>
References: <81087@nixpkgs.nixlore.dev> <81087.patch.ee7becd91863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81087#discussion_r385135925
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/hardware/tlp.nix b/nixos/modules/services/hardware/tlp.nix
> @@ -45,77 +32,64 @@ in
> [...]
> -
> -        wantedBy = [ "sleep.target" ];
> +      services.tlp-sleep = {
> +        # XXX: `tlp suspend` requires /var/lib/tlp to exist in order to save
> +        # some stuff in there. There is no way, that I know of, to do this in
> +        # the package itself, so we do it here instead making sure the unit
> +        # won't fail due to the save dir not existing.
> +        preStart = "mkdir -p /var/lib/tlp";

There's StateDirectory https://www.freedesktop.org/software/systemd/man/systemd.exec.html#RuntimeDirectory=, and there's tmpfiles.d
