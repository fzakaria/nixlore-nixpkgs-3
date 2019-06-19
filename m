From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mullvad-vpn: init at 2019.5
Date: Wed, 19 Jun 2019 09:03:31 +0000
Message-ID: <63420.rc295193356@nixpkgs.nixlore.dev>
In-Reply-To: <63420.r251562553@nixpkgs.nixlore.dev>
References: <63420@nixpkgs.nixlore.dev> <63420.r251562553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63420#discussion_r295193356
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/mullvad/default.nix b/pkgs/applications/networking/mullvad/default.nix
> @@ -0,0 +1,92 @@
> [...]
> +
> +    sed -i 's|\/opt\/Mullvad.*VPN|'$out'/bin|g' $out/share/applications/mullvad-vpn.desktop
> +    sed -i 's|\/opt\/Mullvad.*VPN/resources|'$out'/bin|g' $out/share/mullvad/resources/mullvad-daemon.service
> +
> +    ln -s $out/share/mullvad/mullvad-vpn $out/bin/mullvad-vpn
> +    ln -s $out/share/mullvad/resources/mullvad-daemon $out/bin/mullvad-daemon
> +
> +    install -Dm644 $out/share/mullvad/resources/mullvad-daemon.service $out/etc/systemd/system/mullvad-daemon.service

Can you symbolically link this? This duplicates the file.
