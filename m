From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/cups fixes
Date: Fri, 19 Jul 2019 16:01:14 +0000
Message-ID: <65040.rc305422756@nixpkgs.nixlore.dev>
In-Reply-To: <65040.rc305138271@nixpkgs.nixlore.dev>
References: <65040@nixpkgs.nixlore.dev> <65040.rc305138271@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65040#discussion_r305422756
X-GitHub-Login: matthewbauer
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

Ah ok, can update this. The reason this worked for me is my original branch was off of 19.03, but did not catch this change when rebasing.
