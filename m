From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Allow NetworkManager and wireless together
Date: Sun, 07 Jul 2019 12:56:22 +0000
Message-ID: <64364.rc300865878@nixpkgs.nixlore.dev>
In-Reply-To: <64364.patch.b4044a3f2a56@nixpkgs.nixlore.dev>
References: <64364@nixpkgs.nixlore.dev> <64364.patch.b4044a3f2a56@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64364#discussion_r300865878
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/networkmanager.nix b/nixos/modules/services/networking/networkmanager.nix
> @@ -173,13 +173,24 @@ in {
>          '';
>        };
>  
> +      withSupplicant = mkOption {
> +        internal = true;

Not sure about the internal here.  Also we could use a more generic option like "ignoreWireless"/ "delegateWireless" without naming supplicant as there might be other options in the future.
