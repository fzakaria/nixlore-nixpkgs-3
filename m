From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Split pinentry flavours and enable udisks2 on install media again
Date: Sat, 27 Oct 2018 14:56:22 +0000
Message-ID: <49270.rc228715576@nixpkgs.nixlore.dev>
In-Reply-To: <49270.patch.f6d6ba582b14@nixpkgs.nixlore.dev>
References: <49270@nixpkgs.nixlore.dev> <49270.patch.f6d6ba582b14@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49270#discussion_r228715576
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/profiles/installation-device.nix b/nixos/modules/profiles/installation-device.nix
> @@ -34,6 +34,7 @@ with lib;
>      # Disable some other stuff we don't need.
>      security.sudo.enable = mkDefault false;
>      services.udisks2.enable = mkDefault false;
> +    security.sudo.enable = false;

we already set `security.sudo.enable = mkDefault false;` above ;-)
