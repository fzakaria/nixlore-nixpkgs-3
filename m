From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/cups fixes
Date: Thu, 18 Jul 2019 22:31:08 +0000
Message-ID: <65040.rc305140530@nixpkgs.nixlore.dev>
In-Reply-To: <65040.patch.e9b7085ff8dc@nixpkgs.nixlore.dev>
References: <65040@nixpkgs.nixlore.dev> <65040.patch.e9b7085ff8dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65040#discussion_r305140530
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/printing/cupsd.nix b/nixos/modules/services/printing/cupsd.nix
> @@ -172,7 +172,7 @@ in
>  
>        webInterface = mkOption {
>          type = types.bool;
> -        default = true;
> +        default = false;

I've checked and both Arch Linux and Fedora keep this as true.
Didn't check formally in ubuntu but IIRC they keep it on.

Any extra reasoning why we should change this? It would be unexpected compared to everywhere else.
