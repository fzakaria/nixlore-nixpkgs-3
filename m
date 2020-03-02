From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: add RoutingPolicyRules-related options
Date: Mon, 02 Mar 2020 11:41:24 +0000
Message-ID: <81405.rc386344282@nixpkgs.nixlore.dev>
In-Reply-To: <81405.patch.9897d83f5863@nixpkgs.nixlore.dev>
References: <81405@nixpkgs.nixlore.dev> <81405.patch.9897d83f5863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81405#discussion_r386344282
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/system/boot/networkd.nix b/nixos/modules/system/boot/networkd.nix
> @@ -235,6 +235,21 @@ let
> [...]
> +  checkRoutingPolicyRule = checkUnitConfig "RoutingPolicyRule" [
> +    (assertOnlyFields [
> +      "TypeOfService" "From" "To" "FirewallMark" "Table" "Priority"
> +      "IncomingInterface" "OutgoingInterface" "SourcePort" "DestinationPort"
> +      "IPProtocol" "InvertRule" "Family"
> +    ])
> +    (assertRange "TypeOfService" 0 255)
> +    (assertRange "FirewallMark" 1 4294967295)

Hmm doesn't this break eval with Nix <2.2 on 32bit machines? See also #45722, the issue has been fixed in Nix in https://github.com/NixOS/nix/pull/2378, but AFAICS this is only part of Nix 2.2 (and according to `lib/minver.nix` we support nixpkgs evaluation with at least Nix 2.0).
