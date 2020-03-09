From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/networkd: update configuration options
Date: Mon, 09 Mar 2020 00:12:10 +0000
Message-ID: <82026.rc389421652@nixpkgs.nixlore.dev>
In-Reply-To: <82026.patch.00215e5bc0f0@nixpkgs.nixlore.dev>
References: <82026@nixpkgs.nixlore.dev> <82026.patch.00215e5bc0f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82026#discussion_r389421652
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -303,6 +303,7 @@ let
>    checkDhcpV6 = checkUnitConfig "DHCPv6" [
>      (assertOnlyFields [
>        "UseDns" "UseNTP" "RapidCommit" "ForceDHCPv6PDOtherInformation"
> +      "PrefixDelegationHint"

Withs->With in the commit message. Also, depending on timing, we should not merge this commit before the actual bump to systemd 244 or 245 has happened. Otherwise, users might be confused about using a option that's exposed in the NixOS module system, but silently ignored by systemd.

I'd propose fixing the other parts of this PR and dropping this commit, to not block it on the version bumps.
