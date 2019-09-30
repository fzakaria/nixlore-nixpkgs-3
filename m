From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] nixos/cmt: Update error message when enabling cmt and plasma5
Date: Mon, 30 Sep 2019 11:22:12 +0000
Message-ID: <70047.rc329526716@nixpkgs.nixlore.dev>
In-Reply-To: <70047@nixpkgs.nixlore.dev>
References: <70047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/70047#discussion_r329526716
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

I think the message about plasma5 is irrelevant, many other desktop manager modules already enable libinput by default. How about
```
cmt and libinput are incompatible, meaning you cannot enable them both.
To use cmt you need to disable libinput with `services.xserver.libinput.enable = false`.
```
