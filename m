From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] [WIP] systemd.network: module fixes
Date: Wed, 16 May 2018 09:18:30 +0000
Message-ID: <40573.rc188557052@nixpkgs.nixlore.dev>
In-Reply-To: <40573.rc188515661@nixpkgs.nixlore.dev>
References: <40573@nixpkgs.nixlore.dev> <40573.rc188515661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40573#discussion_r188557052
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -94,7 +94,7 @@ let
>    checkNetwork = checkUnitConfig "Network" [
>      (assertOnlyFields [
>        "Description" "DHCP" "DHCPServer" "IPForward" "IPMasquerade" "IPv4LL" "IPv4LLRoute"
> -      "LLMNR" "MulticastDNS" "Domains" "Bridge" "Bond" "IPv6PrivacyExtensions"

yes, it breaks old configurations that uses those attributes before.

As it's currently not the default for network management, plus the module is already pretty huge, I'd be more in favor of breaking/changing this for unstable/18.09 (with a changelog entry), than introducing a compability shim that blows up the code even more.
