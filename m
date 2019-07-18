From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/cups fixes
Date: Thu, 18 Jul 2019 22:22:15 +0000
Message-ID: <65040.rc305138271@nixpkgs.nixlore.dev>
In-Reply-To: <65040.patch.e9b7085ff8dc@nixpkgs.nixlore.dev>
References: <65040@nixpkgs.nixlore.dev> <65040.patch.e9b7085ff8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65040#discussion_r305138271
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -296,11 +296,16 @@ in
> [...]
> +    environment.sessionVariables.CUPS_DATADIR = "${bindir}/share/cups";
> +
>      systemd.packages = [ cups.out ];
>  
>      systemd.sockets.cups = mkIf cfg.startWhenNeeded {
>        wantedBy = [ "sockets.target" ];
> -      listenStreams = map (x: replaceStrings ["localhost"] ["127.0.0.1"] (removePrefix "*:" x)) cfg.listenAddresses;
> +      listenStreams = [ "/var/run/cups/cups.sock" ]

Don't we want this to be `/run/cups/cups.sock`
* https://github.com/NixOS/nixpkgs/commit/0cf1944c36de87a3fb231adec090bea595092f94

also noticing that there's
https://github.com/NixOS/nixpkgs/blob/f3282c8d1e0ce6ba5d9f6aeddcfad51d879c7a4a/pkgs/misc/cups/default.nix#L44
in the package
