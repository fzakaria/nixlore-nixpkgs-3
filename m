From: "jraygauthier" <jraygauthier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/cupsd: new option for specifying `printers.conf` declaratively.
Date: Tue, 25 Apr 2017 01:09:57 +0000
Message-ID: <23684.rc113089474@nixpkgs.nixlore.dev>
In-Reply-To: <23684.rc112820546@nixpkgs.nixlore.dev>
References: <23684@nixpkgs.nixlore.dev> <23684.rc112820546@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23684#discussion_r113089474
X-GitHub-Login: jraygauthier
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

Not exactly. The difference that matters is that for this particular file we now systematically / always do the linking even when the file exist (in which case we do a backup).
