From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] nixos/networkd: update configuration options
Date: Mon, 09 Mar 2020 00:07:02 +0000
Message-ID: <82026.rc389421267@nixpkgs.nixlore.dev>
In-Reply-To: <82026.patch.00215e5bc0f0@nixpkgs.nixlore.dev>
References: <82026@nixpkgs.nixlore.dev> <82026.patch.00215e5bc0f0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/82026#discussion_r389421267
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -277,7 +278,7 @@ let
>    checkDhcp = checkUnitConfig "DHCP" [
>      (assertOnlyFields [
>        "UseDNS" "RoutesToDNS" "UseNTP" "UseMTU" "Anonymize" "SendHostname" "UseHostname"
> -      "Hostname" "UseDomains" "UseRoutes" "UseTimezone" "CriticalConnection"
> +      "Hostname" "UseDomains" "UseRoutes" "UseTimezone"

Upstream removed it from their docs, but they still allow setting it to keep compatibility.

We will now fail, and force users to migrate to the new setting - which might be the better decision, given we can have these checks at configuration time, and don't need to keep supporting old field indefinitely, as unknown fields are just ignored upstream.
