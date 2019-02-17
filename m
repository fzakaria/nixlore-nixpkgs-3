From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/ledger: init
Date: Sun, 17 Feb 2019 00:06:06 +0000
Message-ID: <55741.rc257482447@nixpkgs.nixlore.dev>
In-Reply-To: <55741.patch.1bc0d79650bd@nixpkgs.nixlore.dev>
References: <55741@nixpkgs.nixlore.dev> <55741.patch.1bc0d79650bd@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55741#discussion_r257482447
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/hardware/ledger.nix b/nixos/modules/hardware/ledger.nix
> @@ -0,0 +1,46 @@
> [...]
> +
> +    installPhase = ''
> +      mkdir -p $out/lib/udev/rules.d
> +      cp 20-hw1.rules $out/lib/udev/rules.d/20-ledger.rules
> +    '';
> +
> +    meta = {
> +      description = "udev rules for Ledger devices";

This is missing the `homepage` attribute that should be the value of the github repo.
