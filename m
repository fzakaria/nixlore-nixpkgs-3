From: "imuli" <imuli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/networking: set broadcast address
Date: Tue, 14 Aug 2018 12:33:39 +0000
Message-ID: <45003.rc209932535@nixpkgs.nixlore.dev>
In-Reply-To: <45003.rc209864502@nixpkgs.nixlore.dev>
References: <45003@nixpkgs.nixlore.dev> <45003.rc209864502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/45003#discussion_r209932535
X-GitHub-Login: imuli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -68,6 +68,16 @@ let
> [...]
> +
> +        broadcast = mkOption {
> +          type = types.str;
> +          default = "+";
> +          description = ''
> +            Broadcast address of the interface. Either an IPv${toString v} address or "+" or "-",
> +            which set or clear the bits of address after prefixLength,
> +            yielding the highest or lowest address in the specified network.

Yeah that makes sense, added. On second thought, perhaps the mechanics of + and - ought to be ignored and just saying that they give the highest and lowest address in the network and the examples would be less confusing.
