From: "rasendubi" <rasendubi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Unbound service improvements
Date: Thu, 15 Sep 2016 21:28:43 +0000
Message-ID: <18630.rc79066094@nixpkgs.nixlore.dev>
In-Reply-To: <18630.patch.22d6c97855b9@nixpkgs.nixlore.dev>
References: <18630@nixpkgs.nixlore.dev> <18630.patch.22d6c97855b9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18630#discussion_r79066094
X-GitHub-Login: rasendubi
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

Can ipv6 address or `localhost` occur here?
