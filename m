From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urxvtd service: init
Date: Thu, 06 Oct 2016 18:43:56 +0000
Message-ID: <19209.rc82256614@nixpkgs.nixlore.dev>
In-Reply-To: <19209.patch.543494b815f7@nixpkgs.nixlore.dev>
References: <19209@nixpkgs.nixlore.dev> <19209.patch.543494b815f7@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19209#discussion_r82256614
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/urxvtd.nix b/nixos/modules/services/x11/urxvtd.nix
> @@ -13,8 +13,7 @@ in {
>      default = false;
>      example = true;
>      description = ''
> -      Enable urxvtd, the urxvt terminal daemon. To use urxvtd, first
> -      "export RXVT_SOCKET=/run/user/$(id -u)/urxvtd-socket" then run
> +      Enable urxvtd, the urxvt terminal daemon. To use urxvtd, run
>        "urxvtc".

Proposal (if you have better wording, please correct me)
``` text
Whether to install a systemd user service for the urxvtd, the urxvt daemon. 
To use urxvtd it must be enabled for each user as described in <systemd-user-services>.  
The command urxvtc can be then used to start new terminals.
```
