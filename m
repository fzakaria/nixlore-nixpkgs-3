From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fusion inventory: 2.3.18 -> 2.3.21, misc. fixes
Date: Tue, 28 Nov 2017 23:42:31 +0000
Message-ID: <32135.rc153657082@nixpkgs.nixlore.dev>
In-Reply-To: <32135.patch.59a737a9220d@nixpkgs.nixlore.dev>
References: <32135@nixpkgs.nixlore.dev> <32135.patch.59a737a9220d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/32135#discussion_r153657082
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/monitoring/fusion-inventory/default.nix b/pkgs/servers/monitoring/fusion-inventory/default.nix
> @@ -1,18 +1,56 @@
> [...]
> +      substituteInPlace $file \
> +        --replace nix-store ${nix}/bin/nix-store \
> +        --replace dmidecode ${dmidecode}/bin/dmidecode \
> +        --replace lspci ${pciutils}/bin/lspci \
> +        --replace lsusb ${usbutils}/bin/lsusb \
> +        --replace /sbin/ip ${iproute}/sbin/ip \
> +        --replace netstat ${nettools}/bin/netstat
> +    done

This method is not robust against future changes. It is generally better to wrap all programs in `$out/bin` with `wrapProgram --prefix PATH : ${lib.makeBinPath [ nix dmidecode … ]}`. Only `/sbin/ip` change is necessary.
