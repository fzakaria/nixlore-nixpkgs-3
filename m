From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/display-managers/auto: remove
Date: Tue, 28 Jan 2020 03:39:36 +0000
Message-ID: <78583.rc371596568@nixpkgs.nixlore.dev>
In-Reply-To: <78583.rc371045274@nixpkgs.nixlore.dev>
References: <78583@nixpkgs.nixlore.dev> <78583.rc371045274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78583#discussion_r371596568
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/tests/common/x11.nix b/nixos/tests/common/x11.nix
> @@ -1,9 +1,14 @@
>  { lib, ... }:
>  
> -{ services.xserver.enable = true;
> +{
> +  imports = [
> +    ./auto.nix

This whole thing could really turn into a common testing lib which I think we actually might need.
But I don't think I really want to improve this more just yet, I'd like to see this in 20.03.
