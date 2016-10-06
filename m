From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] urxvtd service: init
Date: Thu, 06 Oct 2016 18:46:50 +0000
Message-ID: <19209.rc82257214@nixpkgs.nixlore.dev>
In-Reply-To: <19209.rc82140433@nixpkgs.nixlore.dev>
References: <19209@nixpkgs.nixlore.dev> <19209.rc82140433@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19209#discussion_r82257214
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/x11/urxvtd.nix b/nixos/modules/services/x11/urxvtd.nix
> @@ -0,0 +1,49 @@
> [...]
> +  options.services.urxvtd.enable = mkOption {
> +    type = types.bool;
> +    default = false;
> +    example = true;
> +    description = ''
> +      Enable urxvtd, the urxvt terminal daemon. To use urxvtd, first
> +      "export RXVT_SOCKET=/run/user/$(id -u)/urxvtd-socket" then run
> +      "urxvtc".

From the option description without looking at the nix code it is not clear, that this module provides a systemd user service.
