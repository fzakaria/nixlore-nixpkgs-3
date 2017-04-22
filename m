From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: new option for specifying `printers.conf` declaratively.
Date: Sat, 22 Apr 2017 22:46:05 +0000
Message-ID: <23684.rc112820546@nixpkgs.nixlore.dev>
In-Reply-To: <23684.patch.04e08388b260@nixpkgs.nixlore.dev>
References: <23684@nixpkgs.nixlore.dev> <23684.patch.04e08388b260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23684#discussion_r112820546
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -305,6 +321,16 @@ in
> [...]
> +            # version of the file out of the way on common operations (e.g: printing). So the
> +            # current response to this annoying situation is to systematically replace the cups
> +            # version with the declaratively specified one (that is, only when `null != printersConf`).
> +            if [ -e "${rootdir}/etc/cups/printers.conf" ]; then
> +              ln -s --backup=simple --suffix='.O' \
> +                "${rootdir}/etc/cups/printers.conf" "/var/lib/cups/printers.conf"
> +            fi
> +

So the difference to what is done in the following lines is that we do a backup here?
