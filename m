From: "picnoir" <picnoir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networkd: add RoutingPolicyRules-related options
Date: Mon, 02 Mar 2020 14:22:38 +0000
Message-ID: <81405.rc386420500@nixpkgs.nixlore.dev>
In-Reply-To: <81405.rc386344282@nixpkgs.nixlore.dev>
References: <81405@nixpkgs.nixlore.dev> <81405.rc386344282@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81405#discussion_r386420500
X-GitHub-Login: picnoir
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

Hah! Did not know about that.

Removing the check then :(
