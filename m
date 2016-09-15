From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Unbound service improvements
Date: Thu, 15 Sep 2016 21:35:45 +0000
Message-ID: <18630.rc79067335@nixpkgs.nixlore.dev>
In-Reply-To: <18630.rc79066094@nixpkgs.nixlore.dev>
References: <18630@nixpkgs.nixlore.dev> <18630.rc79066094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18630#discussion_r79067335
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/unbound.nix b/nixos/modules/services/networking/unbound.nix
> @@ -12,9 +12,17 @@ let
>  
>    interfaces = concatMapStrings (x: "  interface: ${x}\n") cfg.interfaces;
>  
> -  forward = optionalString (length cfg.forwardAddresses != 0)
> -    "forward-zone:\n  name: .\n" +
> -    concatMapStrings (x: "  forward-addr: ${x}\n") cfg.forwardAddresses;
> +  isLocalAddress = x: substring 0 9 x == "127.0.0.1";

It can be ipv6. As I understand it, the value has to be an ip address, so no localhost. I'll extend `isLocalAddress` to accomodate ipv6 addresses for completeness.
