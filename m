From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/cmt: Update error message when enabling cmt and plasma5
Date: Tue, 01 Oct 2019 09:32:17 +0000
Message-ID: <70047.rc329962103@nixpkgs.nixlore.dev>
In-Reply-To: <70047.rc329526716@nixpkgs.nixlore.dev>
References: <70047@nixpkgs.nixlore.dev> <70047.rc329526716@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70047#discussion_r329962103
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/hardware/cmt.nix b/nixos/modules/services/x11/hardware/cmt.nix
> @@ -47,7 +47,11 @@ in {
>      assertions = [
>        {
>          assertion = !config.services.xserver.libinput.enable;
> -        message = "cmt and libinput are incompatible, you cannot enable both (in services.xserver).";
> +        message = ''
> +          cmt and libinput are incompatible, you cannot enable both (in services.xserver).
> +          plasma5 enables libinput by default. You must declare "services.xserver.libinput.enable = false"

I suppose that's fine too :+1:
