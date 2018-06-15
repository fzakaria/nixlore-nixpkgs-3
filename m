From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Remove legacy cross, add aliases
Date: Fri, 15 Jun 2018 13:25:16 +0000
Message-ID: <42060.rc195731042@nixpkgs.nixlore.dev>
In-Reply-To: <42060.patch.e917979c1eff@nixpkgs.nixlore.dev>
References: <42060@nixpkgs.nixlore.dev> <42060.patch.e917979c1eff@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/42060#discussion_r195731042
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/lib/systems/examples.nix b/lib/systems/examples.nix
> @@ -88,6 +88,19 @@ rec {
> [...]
> +    config = "arm-frc-linux-gnueabi";
> +    platform = {
> +      kernelArch = "arm";
> +    };
> +  };
> +
> +  avr-atmel = {
> +    config = "avr-atmel-linux-avrabi";

Surely it must be `none` not `linux`?
