From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/systemd: apply .link even when networkd is disabled
Date: Wed, 11 Mar 2020 20:21:50 +0000
Message-ID: <82310.rc391246200@nixpkgs.nixlore.dev>
In-Reply-To: <82310.rc390907733@nixpkgs.nixlore.dev>
References: <82310@nixpkgs.nixlore.dev> <82310.rc390907733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82310#discussion_r391246200
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/zerotierone.nix b/nixos/modules/services/networking/zerotierone.nix
> @@ -69,13 +69,14 @@ in
> [...]
> -      OriginalName=zt*
> -
> -      [Link]
> -      AutoNegotiation=false
> -      MACAddressPolicy=none
> -    '';
> +    systemd.network.links."50-zerotier" = {
> +      matchConfig = {

The home `systemd.network` attrset currently has `linkConfig`, `matchConfig`, `networkConfig` etc. Changing that is out of scope for this PR IMHO.
